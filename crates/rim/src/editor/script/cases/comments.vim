set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","  ","-- c","日本語"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","*","x /* y","plain"," */","*/ after","  // bar","  // bar","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","   ) paren","foo // bar","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本 // x","  * mid","日本 // x","XCOMM z","/*","foo // bar","日本語","日本 // x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#","///doc","日本語","  // bar","é # multi","# x","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["• bullet","   ) paren","x /* y","\tc","// foo","/// doc","日本 // x","> q","a."])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,9join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t# tab","   ) paren","  // bar","plain","% p","\tc","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","x /* y","-- c","% p","• bullet"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","  // bar","/*","/// doc","\t# tab","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  * mid","b ","plain","a.","*","plain","a."])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> > s","//","  ","> q","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","• bullet"," */","- item","  * mid","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y"," */","/// doc","\tc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t# tab","\t# tab","-- c","foo // bar",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [">> r","> q","\t# tab","-- c","/// doc","/* a","\tc","plain"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","XCOMM z","","//","> > s","-- c","*","> > s",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,8join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,8join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","#","/* a","/* a","*/ after","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*"," * b","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","","\t# tab"," */","b "," * b","","plain","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本 // x","*/ after","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","> q","- item",">> r","b ","# x","*/ after","\tc","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*","  * mid","\tc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","> q","  ","x /* y","#","#","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","","*/ after","日本語","é # multi","plain","//","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","\tc","///doc","> > s","   ) paren"," * b","-- c","日本 // x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["• bullet","/// doc","日本 // x","> > s","b ","# x","a."," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","/// doc","  * mid","#","> > s","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/// doc","\tc","// foo","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  ","*","> > s","b ","• bullet","日本語","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本 // x","///doc","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本語","-- c","/// doc","/// doc","- item","\tc","// foo","x /* y","日本 // x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  * mid","#","\t# tab","/* a","日本語","","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","b ","/*",">> r","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","#","x /* y","/*","- item","a.","- item",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcq" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","#","\tc","#","% p","é # multi","  ","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","x /* y","XCOMM z","/* a","> > s","*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","- item","/*","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcq" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a.","*","\t# tab","x /* y","-- c","% p"," */","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","*","  ","\t# tab","日本語","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","XCOMM z","#","> > s",">> r","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","-- c","  * mid"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","","#x","% p","• bullet"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [">> r","#x","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","# x","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","/*","# x","/// doc","#x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tc","- item","\t# tab","\t# tab","日本 // x","#","é # multi"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","# x","/*","b "])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","*","x /* y","é # multi","   ) paren","///doc","/// doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["///doc","#","/*","   ) paren","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y"," */","- item","  ","/* a","a."," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["///doc","日本語","foo // bar","plain","XCOMM z","日本語",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","#","日本 // x","  * mid","# x","• bullet"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","b ","\tc","foo // bar","a.","//","b ","a."])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","///doc","//","#","foo // bar","  // bar"," * b"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ) paren","-- c","é # multi","• bullet",">> r","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  * mid","\t# tab","日本語","- item","日本語"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","  ",">> r"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  * mid","• bullet","#x"," */","\tc","//","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","/// doc","-- c","*","foo // bar","日本 // x","日本語","#"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t# tab","日本語"," */","// foo","• bullet","x /* y","#x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcq" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","  ","XCOMM z","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","x /* y","é # multi","/*","x /* y","日本語"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [">> r","#x","日本 // x","*/ after","a.","> q","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcq" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","-- c","plain","XCOMM z","日本 // x","/*","  * mid"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","-- c","  ",">> r","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#x","///doc","  // bar"," * b","> q","#","///doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","• bullet","> q","x /* y","#"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  * mid","x /* y","b ","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tc","日本 // x","  // bar","/*","*","> q",">> r"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*","#","-- c",">> r","x /* y","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "5,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["///doc","//","#","   ) paren","#x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","a.","日本 // x","• bullet","\tc","x /* y","• bullet"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "5,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","*/ after","  * mid","• bullet","  ","#x","  * mid","//","/// doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","é # multi","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ) paren","é # multi","///doc","日本語","XCOMM z","  * mid","*","#","b "])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","% p","   ) paren","/// doc","日本 // x","foo // bar",">> r",">> r"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","b ","","  * mid","> > s","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ) paren","-- c","#x","/// doc"," * b","\tc"," */","é # multi","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,9join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> > s","> q","\tc","*/ after","b ","*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","///doc","\t# tab",">> r"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","\tc","   ) paren","#","XCOMM z"," * b","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","#","• bullet","% p","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","///doc","*","  ","#x","#x","*/ after","> > s","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","日本 // x","日本 // x","#","-- c","- item","/// doc","a."])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["é # multi","b ","plain","x /* y","# x","> > s","\tc","日本 // x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本語","- item","#"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "1,2join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","日本 // x","XCOMM z","日本 // x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本 // x","/* a","#"," * b","#","日本 // x","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["///doc","//","#","a.","  // bar","-- c","# x","a.","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b ","// foo","> > s","*/ after","///doc","- item",">> r",">> r"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  ","#","\tc","foo // bar"," * b","/* a","> > s","x /* y","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","b ","/* a","\tc","*/ after","\t# tab","foo // bar","a.","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tc","# x","a.","  * mid"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","// foo","日本語","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*","foo // bar","","日本語"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcq" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["é # multi","///doc","  // bar","日本語","  // bar"," */","  * mid"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*","é # multi","> > s","x /* y","a.","/*","#"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["• bullet","plain","日本 // x","*","- item","é # multi"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","  ","b ","#x","/*","/// doc","// foo","*/ after","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcq" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本 // x","///doc","/*","foo // bar","/// doc","//","a.","   ) paren","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","*","日本語"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*"," * b","日本語"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> > s","> q","foo // bar","#x","/* a","- item","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","// foo","\tc","- item","é # multi"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","  // bar","% p","日本 // x"," * b","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcq" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*",">> r","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","-- c","#x","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ) paren","/// doc","/// doc"," * b","  * mid"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b ","/*","\t# tab","///doc","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> > s"," * b","  ",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","/* a","% p","é # multi","b ","# x","# x","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","- item","#x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","> q","plain","///doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b ","  * mid","*","日本 // x","é # multi","% p","日本 // x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcq" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","#x","///doc"," * b",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","- item","*/ after","é # multi"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t# tab","//","/* a","  ","/* a","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本語","//","// foo","foo // bar","> > s"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["• bullet"," */","#","• bullet"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","# x",""," * b","/* a","# x","a.","日本 // x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["///doc","• bullet","*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","///doc","\t# tab","% p","日本語","é # multi","// foo","plain","#x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  * mid","   ) paren","   ) paren","日本 // x","\tc","/*","> > s"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本 // x","% p","*","*","b ","*","///doc","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/// doc","foo // bar","• bullet","% p","x /* y","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*","\t# tab"," */","/// doc","#x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [">> r","*/ after",">> r","• bullet","> q","XCOMM z","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#","// foo","/// doc","日本語","*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","b ","-- c","b ","*/ after","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","b ","XCOMM z",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","- item","foo // bar","plain","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","*/ after","/// doc","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","b ","% p","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","  * mid","> q","\t# tab","*/ after","> q","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["• bullet","/* a","/// doc","é # multi","  // bar","a.","   ) paren","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#","\t# tab"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","XCOMM z","/* a",">> r","","","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","///doc","//","\t# tab","#x","日本 // x","   ) paren","> q","a."])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q",">> r","foo // bar","  // bar","é # multi"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b ","#","b ","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本 // x","  * mid",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","é # multi","*","b ","#x","x /* y","日本 // x","% p","*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,9join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","  // bar","/* a",">> r"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","*","é # multi","*/ after","b ","///doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#","-- c"," */","*/ after","*"," * b","日本語"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tc","a.","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  * mid","x /* y","> q","foo // bar","","/* a","  ","#x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","• bullet","• bullet","日本 // x",">> r","% p","plain","plain","#x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","  ","foo // bar","- item","> q","/// doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  * mid","XCOMM z","a.","\t# tab"," */","","","日本語"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  * mid"," */","XCOMM z","x /* y","é # multi","  * mid"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q"," * b","//","/// doc","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","# x","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","b ","é # multi","• bullet","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain",">> r","","> > s"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","日本 // x","*","\t# tab"," * b","/* a","/* a","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","/*","  ","• bullet","x /* y","foo // bar","#x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","> q","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#","// foo","b ","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after",">> r","plain","*/ after","#","# x","//","é # multi","日本 // x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","/// doc","/*","a."])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","  * mid","é # multi","% p","- item","   ) paren"," */","#","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["• bullet","/// doc","plain","/// doc"," */","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本 // x"," * b","\t# tab","# x","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/// doc","  // bar","日本 // x","  ","-- c","foo // bar","  ","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*","é # multi"," */","日本語"," * b","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","• bullet","#x","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a.","> > s","# x","  * mid","plain","  ","a.","*","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","> > s","  * mid","> > s","b ","日本 // x","日本 // x","日本 // x","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,9join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a.","plain","  ","  // bar","/* a","  ","/// doc","> > s","  "])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a"," */","   ) paren","\tc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","• bullet","*","-- c","\t# tab","*/ after","/// doc","/// doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,8join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["• bullet","/// doc","/* a","*/ after","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","• bullet","a.","> > s","- item","/*","> > s","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","#","*","日本 // x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","// foo","/* a","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","> q","  // bar","/// doc","#x","foo // bar","• bullet","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","  // bar","// foo","\tc","//","• bullet","% p","#"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b ","//",">> r","*/ after","> > s","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","foo // bar","> > s","x /* y","/// doc","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","# x","plain"," * b"," */"," */","# x","-- c","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本語","> > s","• bullet","#","日本 // x","> > s","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#x","x /* y","\tc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本 // x","  // bar","///doc","*"," */","  * mid",">> r"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","//","\t# tab","  * mid","*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  * mid","é # multi"," * b","a."])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a.","- item","> > s","- item","x /* y","///doc","*/ after","• bullet","  "])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["///doc","XCOMM z"," */","// foo","#","\t# tab","\t# tab","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["• bullet","foo // bar","  // bar"," */","a.","#x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#","日本語"," */","//","> > s","日本語"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本 // x","/*","é # multi","> q","  * mid"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  ","\t# tab",">> r","  ","/// doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#x","a.","/*","# x","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","\t# tab","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","  * mid","#x","plain","\t# tab","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","//","#","- item","  ","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","  ","\tc","- item","> q","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/// doc","a.","  // bar","plain","#","  // bar","// foo","a."])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*","b ","b ","\t# tab","  ","XCOMM z","日本 // x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","- item","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","///doc","#","• bullet","XCOMM z","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  ","/* a","日本語"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  * mid","  * mid","  * mid","///doc","日本語","XCOMM z","  * mid","#","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,9join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["é # multi","/// doc","% p","> q","plain"," */","• bullet","*/ after","日本 // x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*",">> r","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b ","日本語","% p","/* a","日本語",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tc","\tc","plain","> q","\tc","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#x","///doc","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","foo // bar"," */"," * b","plain","  * mid","日本 // x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [""," */","> > s","日本 // x","#x","/// doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  * mid","  // bar","  * mid","/// doc","","a.","// foo","\tc","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","*",">> r",">> r","  ","日本 // x","/// doc"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> > s","","XCOMM z","a."])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","# x","*/ after"," * b","a.","% p","   ) paren","b "," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["• bullet","*","XCOMM z","#","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#","/*","% p","/*","plain","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","x /* y","a.","x /* y","/* a","","// foo","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  ","// foo","// foo",">> r","é # multi",">> r"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","> q","-- c","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","#","  * mid","///doc","*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#x","// foo"," * b","   ) paren","// foo",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tc","b ","*"," * b","  * mid","• bullet","> > s","% p"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","  * mid","a.","/* a","XCOMM z","//","• bullet"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcq" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","> > s","/*","#x","-- c","x /* y","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","  * mid","> q","日本 // x","plain","  * mid"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a.","a.","//","\tc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q"," */","  ","//","• bullet","# x","\tc","#x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,8join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo"," */","  * mid"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ) paren","   ) paren","\tc","日本 // x","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#","/// doc","   ) paren","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","#x","% p","/// doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcq" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","*","  * mid","• bullet"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","*","/* a","-- c","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["",">> r","> > s","  ",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","// foo","foo // bar",">> r","-- c","  * mid"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","/*","# x","/*","*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","> q","> q","/// doc","*/ after","\t# tab","é # multi","> > s"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/// doc"," */","-- c","  // bar","/// doc"," * b","日本語","- item","• bullet"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*","\tc","a.","foo // bar"," * b","#x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","- item","*/ after","> > s","> > s","\t# tab"," * b","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcq" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [">> r","// foo","% p","/*","% p",">> r","- item","> q",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "7,9join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本 // x","  * mid","é # multi","x /* y","é # multi","> q","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#x","• bullet","plain",">> r","foo // bar","日本語","\t# tab",">> r"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","  // bar","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["• bullet","XCOMM z","> > s","//"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","/*",">> r","*","#x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","plain","  ","日本語","日本語"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","///doc","> > s"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","*","#"," */","  // bar","#","é # multi","// foo","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b ","plain","> q","  * mid","XCOMM z","///doc","日本語","plain","#x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","*","*","   ) paren","*","///doc","# x","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","*/ after"," */","// foo","plain","XCOMM z","/// doc","XCOMM z","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,9join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["• bullet",">> r","/// doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcq" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/// doc","#","• bullet"," * b","# x","\tc","   ) paren","• bullet"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本 // x","é # multi","x /* y","#x","日本語","*/ after","  * mid","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","> > s","//","//","  ","> q"," * b","  "])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","# x","   ) paren","日本 // x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ) paren"," */","b ","  * mid","//","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","> > s","/*","//","a.",">> r"," * b","a."])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本語","\tc","/* a","a.","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","  * mid","# x","/* a","• bullet","/*","  ","///doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,8join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  ","  * mid","é # multi","#x","foo // bar","a.","日本語","• bullet"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","//","/*","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  ","日本語","a.",">> r","*/ after",">> r"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [">> r","日本語",">> r","#x","XCOMM z","#","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","#","foo // bar","","/*","  * mid","• bullet"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  ","  // bar","  ","\t# tab","-- c","#","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","> q","*/ after",">> r","- item","日本語","> > s","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["é # multi","///doc","  * mid","  * mid","/* a","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","日本語","x /* y","b ","-- c","> q","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tc","///doc","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","\t# tab","x /* y",">> r","  ","# x"," */","> > s","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,9join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本 // x","日本語","/// doc","*/ after","> q","foo // bar","> q","> q","\tc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,8join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  * mid","a.","// foo","//","","/// doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tc","///doc","  ","-- c"," * b","• bullet","#","*","///doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","• bullet","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","> > s","x /* y","é # multi","///doc","% p","plain","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#","/*","% p","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcq" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [">> r","\t# tab","\t# tab","  ","// foo",">> r"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","a.","-- c","/* a",">> r"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*","日本 // x","• bullet"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "1,2join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","  ","-- c","  // bar","// foo","///doc","日本 // x","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","% p","• bullet"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","","plain"," */",""," * b","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","- item","   ) paren","> q","XCOMM z"," * b","  * mid","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#","- item","\t# tab",">> r","x /* y","*/ after","XCOMM z","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","#x","   ) paren","> q","   ) paren","日本語","日本 // x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","//","- item","//","> q","日本 // x","b "," * b","/// doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","  ","\tc","// foo","a.","a."])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","é # multi","#","#x","日本語"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "4,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","> q","plain","#"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本 // x","\t# tab","b "])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["• bullet","///doc"," * b","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","a.","///doc","  * mid","","• bullet","   ) paren","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","*","• bullet","///doc","# x","% p","/// doc","b ","• bullet"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,8join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","","x /* y"," * b","//","#","日本 // x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本 // x","• bullet","b "])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["é # multi","/* a","#x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","b ","\tc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["é # multi","/* a","/// doc","  ","// foo"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","日本 // x","# x",">> r","日本語","日本語","///doc",">> r","\tc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [">> r","*/ after","#","*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","plain","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","// foo","日本語","> q","% p","/// doc","// foo","% p","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","> > s","// foo","- item"," */","#x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","*","% p","foo // bar","x /* y","• bullet","*",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","","///doc","日本語","//","XCOMM z","   ) paren","日本 // x","a."])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,9join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","  * mid","a.","日本 // x","日本 // x","é # multi","///doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","日本語","  ","# x","#","• bullet"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["///doc","*/ after","  ","plain","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本 // x","*","#","  "])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","> q","/// doc","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#x","   ) paren","> q","日本語","/// doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#x",">> r","XCOMM z","// foo","/*","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","日本 // x","XCOMM z","#x","- item","/// doc","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","% p","# x","é # multi","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b ","   ) paren","\t# tab","*","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/// doc","XCOMM z","#","  // bar","","é # multi","\t# tab","///doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","# x","# x","// foo","é # multi","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","- item","  * mid"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","b ","\t# tab","# x","/*","XCOMM z","  ","   ) paren","日本 // x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  * mid","• bullet","  "])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","é # multi","> > s","  * mid","b ","#","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tc","b ","é # multi"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","% p","  * mid","plain","日本語"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","é # multi","é # multi"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t# tab","foo // bar","/* a","\tc","plain","> > s",">> r"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","/* a","/// doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "1,2join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","///doc","///doc","\tc","> q","/// doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本 // x","foo // bar","plain","#","日本語"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","/// doc","> q","# x",">> r"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> > s","*","XCOMM z","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","日本 // x","- item","#x","/* a","a."])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","","-- c","- item","% p","#","#","> q","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["é # multi","日本語","#x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a.","/*","> q","b ","#x","*/ after"," * b",">> r"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#x","a.","b ","/* a","   ) paren","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本語","-- c","• bullet","a."])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*","foo // bar","*","foo // bar","日本 // x","*","b "])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#","> q","日本語","*/ after","  ","-- c","foo // bar","  * mid","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","日本語","*/ after","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","#x","*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*","x /* y","x /* y","> > s","/*"," * b","\tc","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*","plain","-- c"," * b","é # multi","  ","日本 // x","/*","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  ","//","b ","\tc","/* a","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["é # multi","é # multi","> > s","#","# x","  ","#","#"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ) paren","XCOMM z","#","#","  * mid","  // bar","x /* y","  // bar","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","//",">> r","   ) paren","> > s","/*","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","> > s","/// doc","日本語","  ","*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q"," * b","# x"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","\tc","// foo","\tc","*/ after","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["• bullet","é # multi","日本語","a."])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tc","plain","  ","> > s","> q","#x","   ) paren","• bullet","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,9join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","/*","x /* y","> > s","• bullet","a.","///doc"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","/// doc"," */","// foo","// foo","% p","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","/* a","#","> > s","% p","plain","foo // bar"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/// doc","/*",">> r","\t# tab","///doc","/// doc"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本 // x","  ","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本 // x","XCOMM z","*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","x /* y","• bullet","b ","XCOMM z","foo // bar",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","b ","","  // bar","*/ after","é # multi","#x","- item","#"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  ","  ","// foo","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/// doc","日本 // x","#"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","*/ after","/*","  * mid"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["é # multi","plain"," */","% p","a.","*","   ) paren","#x"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","","日本語","/// doc","  ","x /* y"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","//","foo // bar","> > s"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  * mid","-- c","*/ after","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","/// doc","é # multi"," * b","*","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","  * mid","- item","  ","b ","b ","","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#x","#x","","# x","• bullet"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","日本語","#x","b ","","a.",""," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#x","a.","\t# tab","  ","#x","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","#","/* a","a."])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","  * mid","/*","  * mid","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","  * mid","- item","plain","*"," */","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","*/ after","-- c","-- c","\tc","-- c","é # multi","#x","\tc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","*","> q","/*","   ) paren","#x","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  * mid","• bullet","\tc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","*","*","% p","- item","foo // bar","b ","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  ","\t# tab",">> r","\tc","plain","//","\t# tab","// foo","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#","plain","日本語","\tc","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","\t# tab","• bullet","","x /* y","日本語","  "])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","日本 // x","#","/// doc","XCOMM z","XCOMM z","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  ","  * mid","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [">> r","plain","///doc","/// doc","// foo",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcq" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [">> r","// foo","   ) paren","- item","#x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","*/ after","#","foo // bar","> > s","foo // bar","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcq" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a.","• bullet","b ","","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  ","日本 // x","///doc","/*","*","*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcq" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar",">> r","x /* y"," */","> q","日本語","\t# tab","\tc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcq" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [">> r","/* a","/*","// foo","   ) paren","","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","日本語","*"," * b","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","% p","# x"," */","é # multi",">> r","  ","-- c","\tc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","/* a","x /* y","\tc","% p","// foo","b "])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//"," */","/* a"," */","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","///doc","/* a"," */","\t# tab","% p","• bullet","/// doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","*","  "])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t# tab","% p","XCOMM z","//"," * b","/// doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","///doc","*","   ) paren","-- c","\tc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*"," */","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b ","  // bar","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcq" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","> q","b ","/*","b "," */","日本語","• bullet","#"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,8join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","% p","日本 // x","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a.","// foo","foo // bar","foo // bar","日本 // x","x /* y",">> r","- item","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcq" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ) paren","/// doc","plain","#x","//","> > s"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> > s","- item","> q","  // bar","/// doc","  // bar","#","///doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","XCOMM z","/// doc","a.","//","-- c","  ","a."])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["• bullet","#","#x","x /* y","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> > s","   ) paren","/* a","// foo","\tc","// foo",">> r"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*"," * b"," * b","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","#x","b ","# x","x /* y","// foo","\tc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","foo // bar","日本語","日本 // x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/// doc","///doc","\t# tab"," * b",">> r","\tc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["é # multi","• bullet","x /* y","-- c","*/ after","/// doc","-- c","> > s"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","\tc",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t# tab","/*","\tc","","• bullet",">> r","/* a","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","*/ after","> > s","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  * mid","#x","• bullet"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#x","a.","/*",">> r","é # multi"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","#x","plain","/*","XCOMM z","\tc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ) paren","日本語","  // bar","b ","é # multi","/* a","// foo","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> > s","/* a","/// doc","  // bar","日本 // x","*","// foo","> q","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/// doc","b ","a.","  // bar","/*","// foo","  // bar",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b ","x /* y","# x"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","\t# tab","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [""," */","/// doc","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a.","b ","/* a","*","  * mid"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","/* a","% p","日本語","  * mid","  // bar"," * b","/// doc","日本 // x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*","/*","//","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [">> r","  ","- item","日本語","> q","\t# tab","\tc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本語","> > s","//","  ","• bullet"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tc","-- c","b ","\tc","","% p","//","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","//","> > s","*/ after","- item","","é # multi","foo // bar","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,9join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","#x","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","x /* y","/// doc","é # multi","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> > s"," */"," */","XCOMM z","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a.","  // bar","日本 // x"," * b","> q","> > s","  // bar","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","plain","  ","• bullet","#","*/ after","#x","   ) paren","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["• bullet","é # multi","\t# tab","#x","*","#"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> > s","*","- item","x /* y","> > s","b ","/*","#"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tc","  ","/* a","/// doc","# x","\tc","# x","XCOMM z","é # multi"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本語","\tc","plain","","//","*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","日本 // x","  ","- item","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","#","// foo","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","> > s","x /* y","a.","  // bar","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","- item","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","   ) paren","  ","é # multi","#x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["///doc"," */"," */","x /* y","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*","*/ after","  * mid","  // bar","> > s","x /* y","///doc",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [">> r","- item","//","- item"," */"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","• bullet","a."])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [">> r","///doc","> q","","/// doc","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#","• bullet","é # multi"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","日本語","x /* y","#","-- c","日本 // x","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","XCOMM z","///doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  * mid","# x","///doc","-- c","\t# tab","#x","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["///doc","  // bar","> > s","% p","• bullet","é # multi","*","b ","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","x /* y"," * b","\tc","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y"," */","> q","///doc","*","  * mid","\t# tab","#x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  ","> > s","% p","a.","> > s","  * mid","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","/* a","","-- c","/*","// foo","> q","#"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","  ","a.","//","   ) paren","foo // bar","> q","日本 // x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","• bullet","é # multi","b "])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","# x","日本 // x","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["///doc","• bullet","","- item","  ","XCOMM z","> > s","\t# tab","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","// foo","   ) paren","#","/// doc","• bullet"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","/*","  // bar","  * mid"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","  ","\t# tab","# x","/// doc","foo // bar","  // bar","   ) paren","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","• bullet","///doc","/* a","plain","XCOMM z"," */","> q","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","日本 // x","*/ after","XCOMM z","• bullet"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","- item","*/ after","é # multi","*","// foo","#x","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["///doc","b ","#x","/*","   ) paren","日本 // x","• bullet"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  * mid","///doc","  * mid","*","/// doc","  * mid","/* a","日本語"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["• bullet","///doc",">> r","b ","> > s","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本語","# x","*/ after","plain","/* a","  * mid"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","  // bar"," */","  ","b ","/*"," */","foo // bar","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*","*","\tc","plain","  * mid","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["é # multi","日本語","- item","- item",">> r","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","\tc",">> r","  ",""," */","/*","a.","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t# tab","> q","b ","> q","#","foo // bar","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本 // x","foo // bar","b ","#","#","\t# tab","  ","日本語"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","  * mid","plain","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a.","  * mid","- item","///doc","  * mid","> > s"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */"," * b","a.","///doc","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","日本語","-- c","日本語","//","x /* y"," */","#x","• bullet"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["é # multi","///doc","XCOMM z","\t# tab","/// doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> > s","\t# tab","// foo","-- c","> q","XCOMM z","> q","\tc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","> q"," * b","日本 // x","  ","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","XCOMM z","a.","///doc","*","-- c","XCOMM z","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","# x","  // bar","XCOMM z","XCOMM z","% p","-- c","///doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","日本 // x","   ) paren","日本語"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["é # multi","日本語","// foo","XCOMM z","\t# tab","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","日本 // x","*/ after","é # multi"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","x /* y","*/ after","/// doc","  "])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["///doc","*/ after","/* a","b ","a.","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","- item","- item","b ","# x","//","XCOMM z","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","  // bar","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*","日本語","   ) paren","日本語","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/// doc","x /* y","#","\t# tab","/* a","/*","> q","  "])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a.","> q","#","-- c","/// doc","///doc","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","a.","% p","   ) paren","  ","é # multi"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","//","é # multi","> q","# x","x /* y","• bullet","- item","b "])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,9join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","plain","#x","\tc","b ","foo // bar","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcq" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [">> r","#x","XCOMM z","> > s","plain",">> r","plain","b "])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本 // x",">> r","-- c","a.","> q","b "])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b ","#","#","-- c","  // bar","> > s","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","// foo","x /* y","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  * mid","foo // bar","// foo","/*","-- c","XCOMM z","é # multi"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","///doc","*",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#x",">> r",">> r"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after",">> r","#x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> > s","  * mid","plain","///doc","/// doc"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","# x","/* a","/*","/* a","// foo","a."])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","plain","XCOMM z","\tc","  // bar","*","","  * mid","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,9join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar"," */","// foo","a.","b ","#","\tc","#"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","foo // bar","XCOMM z","/// doc","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [">> r","% p","> q","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcq" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","% p","   ) paren","# x","  * mid","// foo","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","\tc","//","é # multi"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo"," */","\t# tab","  // bar","日本 // x","*/ after","","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["///doc","/*","  ","XCOMM z","• bullet"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  ","","plain","   ) paren","- item","  ","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "3,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","• bullet",">> r","> q","-- c"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcq" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","\tc","  ","*","/// doc","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","• bullet","*","foo // bar","-- c","  * mid","foo // bar","é # multi"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","% p","\t# tab","","# x","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","*/ after"," */","> q","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b ","\tc","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b ","\t# tab","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","é # multi","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","/* a","  * mid","a.","  // bar","plain","  * mid","% p","a."])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [">> r","plain","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["é # multi","*","é # multi"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a.","x /* y","-- c","/// doc","plain"," * b","é # multi","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*","- item","#","#x","foo // bar","  ","// foo","\t# tab","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,9join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,9join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","- item","- item","/*","/// doc","# x","// foo","\tc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["///doc","//","*/ after","\t# tab","b ","/*","#x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ) paren","x /* y","/// doc","/*"," */","b ","a.","XCOMM z","> > s"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","é # multi","\tc"," * b","• bullet","  * mid"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","   ) paren","/// doc","/*","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","日本語","//","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#","# x","> q","# x","- item","plain","/// doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","*/ after",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["• bullet","/* a","  ","b ","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本語","","é # multi","/* a","% p","/*","  "])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b ","   ) paren","x /* y","\tc","XCOMM z","- item","% p","b ","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["///doc","XCOMM z",">> r",">> r"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcq" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","   ) paren","# x","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["é # multi","  "," */","   ) paren","/*","///doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","- item","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","#x","#x","• bullet","% p","\t# tab","*","*/ after","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */",">> r","/*","/// doc","plain","/// doc","*","/// doc","b "])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#x","//","   ) paren","///doc","x /* y","% p","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  * mid","日本 // x"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*","// foo","b "])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  * mid","日本語","> > s"," * b","> q","*/ after"," * b","#"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","x /* y","  * mid"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","# x","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","","% p",">> r","plain","   ) paren","é # multi","///doc","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#x","*"," * b","///doc","  ","",">> r","  ","a."])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","x /* y","#","*","\tc"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","  * mid","日本語","///doc","*","","  // bar","a."])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","*/ after","> q","XCOMM z",">> r","/// doc","/* a",">> r"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","日本 // x","*/ after","/* a","a.","日本語",">> r","",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*","• bullet","x /* y","#"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","#x","#x","a.","XCOMM z","  ","- item"," */","///doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","- item","","% p"," */","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  ","   ) paren","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b"," */","/// doc","#x","• bullet"," */","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#x","///doc","\t# tab","/*","- item","# x","\t# tab","*","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,9join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,9join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","- item"," */"," */","# x","*/ after","- item","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "7,8join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","///doc","\tc","• bullet","# x","> q","  * mid","% p","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  * mid","> > s","b ","  ","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcq" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","a.","  // bar","• bullet","b ","/* a","// foo","• bullet"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","日本 // x","/// doc","foo // bar","> > s","","// foo","*","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","/*"," */","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","#","> > s","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","// foo","• bullet","x /* y","> > s"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*","","#x","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/// doc","#","// foo","日本語","#x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","XCOMM z","\t# tab","/* a"," * b","#x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","a.","a.","#x","\tc","\t# tab","> > s"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","\tc","- item","plain","*","日本 // x","> > s"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","///doc","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> > s","-- c","","é # multi","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcq" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","//","*/ after","• bullet","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","• bullet","  // bar","\t# tab",">> r","/* a"," * b","///doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","plain","#"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","*/ after"," * b","/*",">> r","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","/// doc","> q","\tc",">> r"," */","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> > s",""," * b","XCOMM z","x /* y","   ) paren","> q","é # multi"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["é # multi","// foo","/*","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b ",">> r","-- c","XCOMM z","*","x /* y","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","///doc","/*","• bullet"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["///doc","-- c","# x","/// doc","///doc","日本語","% p","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","*/ after"," * b","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","-- c","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","# x","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","é # multi","é # multi","\tc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#x","b ","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","   ) paren",">> r","b ","*/ after","> > s"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","% p","> > s","日本語"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["• bullet"," */","b ","  ","# x","% p","  * mid"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  * mid","///doc",">> r","% p","#x","// foo","///doc"," * b","#x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","• bullet","//","• bullet","日本語","/// doc","日本 // x","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","b ","///doc","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> > s","-- c","XCOMM z","/// doc","\tc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t# tab","\t# tab","*","> > s","a."," */","   ) paren","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b ","#","• bullet","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","  * mid","日本語","*/ after","/// doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["• bullet","  // bar","foo // bar","> q","-- c","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#","#x","plain","/*","\t# tab","\t# tab","日本 // x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar"," */","# x","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["///doc","日本 // x","plain","*/ after","*/ after","日本語","# x","> q","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> > s","XCOMM z","- item","///doc","","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","- item","*/ after","• bullet","#","/// doc","   ) paren","/*","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//",">> r","% p","% p","///doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["é # multi","# x","/// doc","> q","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item"," */","日本 // x","  // bar","b ","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x"," * b","   ) paren","  * mid","• bullet","XCOMM z","a.","#x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [""," * b","a.","  ","\tc","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本語","\tc","> > s","*/ after","/// doc","-- c","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b ","/* a"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ) paren","","é # multi"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","b ","#x","b ","-- c"," */","\tc","b ","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [">> r","*","// foo","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","# x",">> r"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","/*","#x","- item","é # multi"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcq" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","  // bar","\tc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本 // x","\tc","//"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b ","\tc","plain","foo // bar"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [">> r","   ) paren","> > s","// foo","// foo","//","/// doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","> q","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#x","   ) paren","plain","\tc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#","x /* y",">> r","x /* y","*","/// doc","> > s","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/// doc","/* a","foo // bar"," */","-- c","/// doc","  // bar","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  ","  * mid","a.","   ) paren",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","x /* y","b "])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","plain","日本 // x"," */","/// doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t# tab","*","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#x","// foo","/* a","   ) paren","日本語","/// doc","• bullet","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本語","XCOMM z","#","  ","a.","foo // bar","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["• bullet","• bullet","% p","//"," * b","/* a","plain","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","é # multi","XCOMM z"," */","","  // bar","日本 // x","b "])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  * mid","#","#"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","  * mid","> q","/* a","XCOMM z","#","//","foo // bar","日本 // x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t# tab","- item","","/// doc","// foo","é # multi","foo // bar","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#","% p","a.","\tc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tc","*","\t# tab","\t# tab","> > s","plain","日本語","// foo","#"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,9join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","  * mid","日本語",">> r","XCOMM z","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcq" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","//","\tc","> q","日本 // x","/// doc","//","  * mid","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","日本語","> > s","> > s",">> r","plain","b "])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "3,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ) paren","","a."," */",">> r","XCOMM z",">> r","plain","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","#x","/// doc","foo // bar","% p","> > s"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["é # multi","*/ after"," * b"," * b","é # multi","\tc","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*","• bullet","日本語","foo // bar","/// doc","/*","-- c","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本 // x","- item",">> r","  // bar","//","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p"," * b","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a.","/*","plain"," */","\t# tab","// foo","日本語"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","  * mid","  * mid","*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  * mid","é # multi"," */","\t# tab"," */","> > s",">> r","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/// doc","\tc","/// doc","///doc","/*","/*","*","é # multi","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/// doc","é # multi"," */","/* a","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","-- c","/// doc","#x","- item","   ) paren","é # multi","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","日本 // x","b ","日本 // x"," * b","foo // bar","> > s"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["• bullet","  ","# x","  ","XCOMM z","a."])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#","*",">> r","a."])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["• bullet","*/ after","foo // bar","a.","a.","# x","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#x","///doc","/// doc","//","% p","é # multi","> > s","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcq" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  "," * b","foo // bar","é # multi","日本語","日本 // x","   ) paren","plain","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","# x","","///doc","///doc","-- c","  ","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","日本 // x","日本語","> q","//","\tc","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","*/ after",">> r"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [">> r",""," */","\t# tab","-- c","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","x /* y","//"," * b","a."])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "1,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","-- c","é # multi","XCOMM z","// foo","plain","// foo","   ) paren","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#x","\tc","   ) paren","> > s"," */",">> r","// foo","> > s","*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 5gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#","b ","foo // bar","/*","日本 // x","///doc","/* a","","#x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,9join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本 // x","  * mid","  ","/// doc","b ","plain","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","//","","a.","///doc","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","é # multi","/// doc","/// doc","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","\tc","#",">> r","a.","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  ",">> r","-- c","• bullet","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","a.","\t# tab","% p","日本語"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","#x","日本語"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b ","a.","///doc","# x","x /* y","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["///doc","/*","b ","*","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tc","% p"," * b"," */","b "])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> > s"," * b","\t# tab","XCOMM z","*/ after","  ","#","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","\t# tab","  // bar","/// doc","  ","foo // bar","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ) paren","","//","# x","*","b ","> > s","plain","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*","a.","> q","é # multi","\tc","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#","% p","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tc","*/ after"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["é # multi","é # multi",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","#","# x","plain","#x","*","> > s","\tc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["///doc","#x","• bullet","\tc","> q","plain","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a.","foo // bar","// foo","> q","\t# tab","*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcq" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["///doc","//"," */","*","  * mid","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x"," */","  // bar","a."])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "3,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> > s","x /* y","/// doc"," */"," */","#x","-- c","\tc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","/* a","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  * mid","\tc","b ","   ) paren","plain","/* a","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","é # multi","a.","x /* y","a."," * b","• bullet","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","plain",">> r","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","x /* y","  // bar","a.","• bullet","///doc","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["• bullet","é # multi","///doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["é # multi"," * b","> q","% p","\tc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcq" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t# tab","é # multi"," * b","","","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","b ","  // bar","x /* y","#x","x /* y","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","a.","  * mid","///doc","  * mid"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","é # multi","# x","\tc","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","b ","foo // bar","   ) paren","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "3,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本 // x","","#x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本語","","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  * mid","  ","x /* y","日本語","x /* y","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","   ) paren","日本語","/// doc","a.","-- c","日本 // x","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#x","","// foo","b ","foo // bar"," * b","/* a","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","\t# tab","x /* y","é # multi","a.","*/ after","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","% p","b ","日本 // x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*","/*",">> r","\tc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a.","> q","plain","b ","/* a","/*","b "])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b ","日本語"," * b","> q","\t# tab","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> > s","plain","// foo","> q","x /* y","  * mid",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  * mid","//","foo // bar","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  * mid","XCOMM z","plain","% p","- item","% p","é # multi","日本 // x","é # multi"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","\tc","é # multi"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","> > s","- item","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","   ) paren","a.","/// doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> > s","• bullet",">> r","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","foo // bar","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","-- c","//","é # multi","#","-- c","日本語"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","*","> > s","  * mid"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/// doc","/*","","///doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["///doc","  // bar","日本 // x","foo // bar","-- c","*/ after",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","\t# tab","% p","/// doc","é # multi","% p","-- c","*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*","  * mid","///doc","% p","- item","/// doc","日本語"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","\tc","/*","*/ after","a.","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  ","日本 // x","日本語","a."])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "3,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#x","/* a","   ) paren","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本語","foo // bar","*/ after",">> r","é # multi","  ","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["• bullet","plain",">> r","plain","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","  // bar","  * mid","\t# tab","*/ after","*","foo // bar","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"sr:/*,m: *,e: */,://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcq" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,8join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","\t# tab","日本語","日本 // x","> > s","• bullet"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","  ","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#x","日本語","/*","- item"," */","> > s","*/ after","a."])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=jMB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  ","/* a","b ","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b ","a.","// foo","XCOMM z"," */","\tc","/*","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b: #\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tc","- item","  ","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","","- item",">> r","  // bar","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","//","日本語","% p","foo // bar","x /* y","> > s","日本語"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本語","XCOMM z","- item","  * mid","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tc","\t# tab","% p","*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","// foo","*","///doc","日本 // x","# x","foo // bar","日本 // x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> > s","//","*"," */","\t# tab","  // bar","a.","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#","#","% p","x /* y","   ) paren","/// doc","\t# tab",">> r"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcq" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*",">> r","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","• bullet",">> r","  // bar","日本 // x","  // bar","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","é # multi","> > s"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> > s","foo // bar","/// doc","#","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","/* a","\tc","#","x /* y","a."])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*","• bullet","\t# tab","//","foo // bar","a.","// foo","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","-- c"," * b","-- c",">> r","///doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["é # multi","  ","#","• bullet"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["é # multi","-- c","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","  // bar","é # multi","> > s","XCOMM z","% p","//",">> r","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t# tab","*/ after","///doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"://,:///\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  ","é # multi","\tc","/// doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","// foo","  "])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","XCOMM z","#x"," */","b ","b ","///doc","///doc"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本 // x","/*","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a.","  * mid","///doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"fb:-,:--\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","XCOMM z"," */","/*","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","","\t# tab","> > s","#","/*","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","   ) paren","plain","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*","\t# tab","a."])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本語","• bullet"," */","a.","#x"," */","//","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","/* a","  "])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","- item","foo // bar","  * mid","  ","% p","#","*/ after","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","/*","a.","> q","日本 // x","///doc",">> r","   ) paren","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "4,7join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  * mid","b ","\t# tab","> > s"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  ","#x","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#x","日本 // x","/* a","///doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","foo // bar","# x","日本 // x","-- c","% p","///doc","/*",">> r"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=M" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  ","# x","XCOMM z","/// doc","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","a.","// foo","- item","#","-- c","• bullet","  * mid","日本 // x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","% p","日本語"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "set fo=B" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["• bullet","% p","  // bar"," * b","/// doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s:{,m: ,e:}\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*","% p","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"O:#,b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqjB" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","  ","  // bar","\t# tab","é # multi","\t# tab","///doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"\\,x:y,b: -\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["日本語","日本語","• bullet"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","///doc","","XCOMM z","日本 // x",">> r","XCOMM z","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","#","日本 // x","/*","# x","//","//","% p","   ) paren"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "5,6join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["#","  "," */","XCOMM z","% p","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","XCOMM z","• bullet"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"nb:>,:>>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","-- c","日本 // x","x /* y","   ) paren",">> r","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"b:#,n:>\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*","","  // bar","/// doc","  // bar","- item","> > s"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","% p","> > s","日本 // x","a.","/* a","  // bar","a.","/// doc"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,8join" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["• bullet","   ) paren","• bullet","//","/* a","# x","\t# tab","> > s"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(getpos("'[")) . string(getpos("']")) . string(getpos("'.")) . changenr()
endfunction
try | execute "let &com = \"xyz:q,:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fo=tcqj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4J" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
let g:r=[]
try | execute "set com=abc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &com . \"|\" . &fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &l:com . \"|\" . &g:fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
echo join(g:r, "\n")
"---
let g:r=[]
try | execute "set com=b:" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &com . \"|\" . &fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &l:com . \"|\" . &g:fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
echo join(g:r, "\n")
"---
let g:r=[]
try | execute "set com=b:#," | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &com . \"|\" . &fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &l:com . \"|\" . &g:fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
echo join(g:r, "\n")
"---
let g:r=[]
try | execute "set com=b:#,,x:y" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &com . \"|\" . &fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &l:com . \"|\" . &g:fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
echo join(g:r, "\n")
"---
let g:r=[]
try | execute "set com=z:#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &com . \"|\" . &fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &l:com . \"|\" . &g:fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
echo join(g:r, "\n")
"---
let g:r=[]
try | execute "set com=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &com . \"|\" . &fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &l:com . \"|\" . &g:fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
echo join(g:r, "\n")
"---
let g:r=[]
try | execute "set com=:#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &com . \"|\" . &fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &l:com . \"|\" . &g:fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
echo join(g:r, "\n")
"---
let g:r=[]
try | execute "set com=b:#,:%" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &com . \"|\" . &fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &l:com . \"|\" . &g:fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
echo join(g:r, "\n")
"---
let g:r=[]
try | execute "set com+=:;" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &com . \"|\" . &fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &l:com . \"|\" . &g:fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
echo join(g:r, "\n")
"---
let g:r=[]
try | execute "set com-=:%" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &com . \"|\" . &fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &l:com . \"|\" . &g:fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
echo join(g:r, "\n")
"---
let g:r=[]
try | execute "set com^=n:>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &com . \"|\" . &fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &l:com . \"|\" . &g:fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
echo join(g:r, "\n")
"---
let g:r=[]
try | execute "set com+=b:#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &com . \"|\" . &fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &l:com . \"|\" . &g:fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
echo join(g:r, "\n")
"---
let g:r=[]
try | execute "set com&" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &com . \"|\" . &fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &l:com . \"|\" . &g:fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
echo join(g:r, "\n")
"---
let g:r=[]
try | execute "set com=a\\,b:c" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &com . \"|\" . &fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &l:com . \"|\" . &g:fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
echo join(g:r, "\n")
"---
let g:r=[]
try | execute "set fo=z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &com . \"|\" . &fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &l:com . \"|\" . &g:fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
echo join(g:r, "\n")
"---
let g:r=[]
try | execute "set fo=tcqjz" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &com . \"|\" . &fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &l:com . \"|\" . &g:fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
echo join(g:r, "\n")
"---
let g:r=[]
try | execute "set fo+=a" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &com . \"|\" . &fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &l:com . \"|\" . &g:fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
echo join(g:r, "\n")
"---
let g:r=[]
try | execute "set fo-=j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &com . \"|\" . &fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &l:com . \"|\" . &g:fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
echo join(g:r, "\n")
"---
let g:r=[]
try | execute "set fo-=q" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &com . \"|\" . &fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &l:com . \"|\" . &g:fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
echo join(g:r, "\n")
"---
let g:r=[]
try | execute "set fo^=n" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &com . \"|\" . &fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &l:com . \"|\" . &g:fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
echo join(g:r, "\n")
"---
let g:r=[]
try | execute "set fo=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &com . \"|\" . &fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &l:com . \"|\" . &g:fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
echo join(g:r, "\n")
"---
let g:r=[]
try | execute "set fo&" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &com . \"|\" . &fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &l:com . \"|\" . &g:fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
echo join(g:r, "\n")
"---
let g:r=[]
try | execute "set fo=t,c" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &com . \"|\" . &fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &l:com . \"|\" . &g:fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
echo join(g:r, "\n")
"---
let g:r=[]
try | execute "set fo+=jj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &com . \"|\" . &fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &l:com . \"|\" . &g:fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
echo join(g:r, "\n")
"---
let g:r=[]
try | execute "set fo-=x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &com . \"|\" . &fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &l:com . \"|\" . &g:fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
echo join(g:r, "\n")
"---
let g:r=[]
try | execute "set comments?" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &com . \"|\" . &fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &l:com . \"|\" . &g:fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
echo join(g:r, "\n")
"---
let g:r=[]
try | execute "set formatoptions?" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &com . \"|\" . &fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &l:com . \"|\" . &g:fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
echo join(g:r, "\n")
"---
let g:r=[]
try | execute "set com&vim" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &com . \"|\" . &fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &l:com . \"|\" . &g:fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
echo join(g:r, "\n")
"---
let g:r=[]
try | execute "setlocal fo+=w" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &com . \"|\" . &fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &l:com . \"|\" . &g:fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
echo join(g:r, "\n")
"---
let g:r=[]
try | execute "setlocal fo?" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &com . \"|\" . &fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &l:com . \"|\" . &g:fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
echo join(g:r, "\n")
"---
let g:r=[]
try | execute "set fo<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &com . \"|\" . &fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &l:com . \"|\" . &g:fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
echo join(g:r, "\n")
"---
let g:r=[]
try | execute "set com<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &com . \"|\" . &fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
try | execute "echo &l:com . \"|\" . &g:fo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, &com . "|" . &fo)
echo join(g:r, "\n")
