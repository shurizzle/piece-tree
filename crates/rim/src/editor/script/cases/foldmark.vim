set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x */ y","// d {{{","/* c {{{ */","# x","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// d {{{","x /* y","x */ y","/* a","> q","// foo","// foo","// foo","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","int main() {","e }}}1","//","XCOMM z","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","*/ after","x /* y","b }}}","// d {{{","","int main() {","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["e }}}1","","plain","*/ after","b }}}","// foo","*/ after","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","% p","b }}}","// foo","","// d {{{","e }}}1","b }}}","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","% p","// d {{{","% p","> q","/*","% p","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p"," */","plain","-- c","# x"," */"," */","foo // bar","\t# tab"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","/* a","foo // bar","b }}}","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// d {{{","a {{{","\t# tab","/*","x /* y","\t# tab","XCOMM z","// foo",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","int main() {","x */ y","foo // bar"," * b","// foo","//","  // bar","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t# tab","*/ after","// foo","> q","% p",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","//","*/ after","/* c {{{ */","//","x /* y","# x","b }}}","  // bar","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","x /* y","% p","/* c {{{ */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","> q","/* a","% p","x */ y","// d {{{","","# x","x */ y","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","// foo","% p","- item","// foo","# x","int main() {","/* a","e }}}1","// d {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","a {{{","*/ after","> q","/* a","x /* y */","XCOMM z","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","x /* y */","x /* y","plain","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","> q"," */","> q","// d {{{","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* c {{{ */","// d {{{","plain","*/ after","*/ after"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","a {{{","\t# tab","e }}}1","% p","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","int main() {","//"," */","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","a {{{","plain","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","*/ after","// foo"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t# tab","XCOMM z","plain"," */","\t# tab","/* c {{{ */","// d {{{","x /* y */","-- c","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y */","x */ y","b }}}","/* c {{{ */","// d {{{","  // bar","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","foo // bar","b }}}","# x"," * b","/* c {{{ */","% p","e }}}1","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","- item","-- c","foo // bar","x /* y","","b }}}"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","e }}}1","- item","/*","// d {{{","// d {{{"," */","//","plain","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x */ y","b }}}","// foo","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","//","","> q","// d {{{","b }}}"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["e }}}1","\t# tab","int main() {","b }}}","a {{{","-- c","a {{{"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","x /* y","XCOMM z","XCOMM z","-- c","XCOMM z","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","plain","foo // bar","// d {{{","a {{{","int main() {","- item","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{"," */","a {{{","# x","","XCOMM z","a {{{","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar"," */","-- c","XCOMM z","b }}}","a {{{","e }}}1","//","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","x /* y","foo // bar","% p","a {{{","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","foo // bar","/*","\t# tab"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* c {{{ */","x /* y */","- item","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","e }}}1","-- c","/*","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x */ y","-- c","x /* y */",""," */","e }}}1","/* c {{{ */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","foo // bar"," * b","# x","/*","XCOMM z","e }}}1","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","XCOMM z","XCOMM z","x /* y","x /* y","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","/* a"," * b","  // bar","x /* y */","int main() {"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t# tab","foo // bar","# x","foo // bar","// d {{{","> q","# x","-- c","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","\t# tab","// d {{{","","x */ y","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x */ y","# x","  // bar","-- c","e }}}1"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// d {{{","> q","x */ y","# x","/*","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","> q","//","\t# tab"," */","// foo"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","# x","XCOMM z","x */ y","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","a {{{","// d {{{","-- c","x /* y","x /* y */","% p","*/ after","x /* y","int main() {"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x */ y","x */ y","int main() {","  // bar","plain","/*","// foo","x /* y */","-- c","a {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","//","e }}}1","\t# tab","int main() {","% p","XCOMM z","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","/* c {{{ */","- item","// foo","# x","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {"," * b","// foo"," */","e }}}1"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","# x","# x"," * b","x /* y */"," * b","x /* y","b }}}","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","% p","  // bar","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// d {{{","a {{{","  // bar","// d {{{","x /* y */","- item","XCOMM z","# x","","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","//","-- c","*/ after","XCOMM z","// d {{{","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["e }}}1","/* a","x /* y","\t# tab","foo // bar","foo // bar","a {{{","x /* y","int main() {"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","*/ after","x /* y","> q"," */","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","a {{{","foo // bar","x /* y","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","foo // bar","% p","b }}}","\t# tab","","// foo","/* a","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","foo // bar","\t# tab","  // bar","plain","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","// d {{{","// d {{{","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","XCOMM z","-- c","//"," * b","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","//","plain","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","// d {{{","","e }}}1","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z"," * b","","b }}}","//","/* a","/*","// foo","/* c {{{ */","int main() {"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","// d {{{","x */ y","XCOMM z","plain","// d {{{","*/ after","e }}}1"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* c {{{ */","  // bar","% p","int main() {","int main() {","","plain","-- c","/* c {{{ */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","e }}}1"," */","","a {{{","x /* y","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b"," * b","// foo","","int main() {","/* a","// d {{{","// foo","XCOMM z","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// d {{{","x /* y","int main() {"," */","- item"," */","> q","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","XCOMM z","//","# x","x /* y","","/* c {{{ */","/*","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* c {{{ */","// foo","// foo","-- c","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","a {{{","","a {{{","","// d {{{","x /* y */","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","foo // bar","x */ y","/*","// foo"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","x */ y"," * b","//","/*","","a {{{","x /* y */","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","//","# x","x /* y",""," * b","-- c","x /* y */","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","x /* y */","a {{{","/*","// foo","-- c","// d {{{","// d {{{","% p","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","XCOMM z","x */ y","x /* y","b }}}","x /* y */","\t# tab","\t# tab","","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","x /* y","foo // bar","  // bar","XCOMM z"," */","- item","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* c {{{ */","  // bar","*/ after","x /* y */","","e }}}1","b }}}"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","x /* y */"," */","% p","\t# tab","x /* y */","\t# tab","","\t# tab","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","-- c","*/ after","  // bar","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","> q","// d {{{"," * b","% p","x */ y","//","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","/* c {{{ */","//","  // bar","XCOMM z","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","\t# tab","int main() {","e }}}1","plain","> q","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","x /* y */","/* a","foo // bar","b }}}","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","e }}}1","plain","// d {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","plain","/*","> q","% p","b }}}","plain","x /* y","XCOMM z","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","\t# tab","e }}}1"," */","  // bar","\t# tab","x /* y */","x /* y */","/*","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","plain","// foo","*/ after","// foo","/* a","- item","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","- item","e }}}1","\t# tab","-- c","x */ y","/* c {{{ */","// d {{{","","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","/* a","plain","// d {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","/* c {{{ */","a {{{","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","// d {{{","# x","x /* y */","int main() {","x /* y","% p","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","- item","-- c","/*","*/ after"," */","- item"," * b","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","% p","b }}}","XCOMM z","b }}}","foo // bar","int main() {","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","> q","> q","// d {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","  // bar","> q","> q","int main() {","/* a","// foo","x */ y"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","# x","e }}}1","/*"," * b","x /* y","  // bar","b }}}","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","a {{{","foo // bar","\t# tab","int main() {"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","% p","XCOMM z","/* a","x /* y","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x */ y"," * b","//","a {{{","b }}}"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","*/ after","-- c","# x","int main() {"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","\t# tab","plain","// d {{{","\t# tab","XCOMM z","// d {{{","- item","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["e }}}1","-- c","> q","x */ y",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","\t# tab","foo // bar"," * b"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","foo // bar","x /* y */","x /* y","/* c {{{ */"," * b"," * b","/* c {{{ */","x /* y */","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y */","# x","/*","XCOMM z","XCOMM z","x /* y */","% p","> q"," */","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","> q","// d {{{","x */ y","# x","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","e }}}1","e }}}1","foo // bar","-- c","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","b }}}","x */ y","*/ after","x */ y","-- c","% p","foo // bar","- item"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","XCOMM z","x /* y","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","e }}}1","b }}}","plain","e }}}1","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x */ y","> q","// d {{{"," */","x */ y","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","% p","\t# tab","-- c","x /* y","//","a {{{","int main() {","/*","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","/*","e }}}1","//","/*","plain","e }}}1","x /* y */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","\t# tab","x */ y","  // bar","x */ y","x /* y */","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","x /* y","/*","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","*/ after","\t# tab"," * b","> q"," * b","plain"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","","*/ after","a {{{","/*","-- c","b }}}"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","e }}}1","*/ after","- item","//","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","x /* y */","% p","x /* y","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","- item","int main() {","x /* y */","// d {{{","-- c","x /* y","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","-- c","/* a","int main() {","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","a {{{","\t# tab","foo // bar","x /* y */","x /* y */"," */"," */","//"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","# x"," * b","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","\t# tab","/*","x /* y */","b }}}","x /* y","x /* y */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","/* a","/*","a {{{","x */ y","\t# tab","a {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","x /* y */","x /* y */","# x"," * b","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","/* c {{{ */","- item","plain","int main() {"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","plain","/* a","e }}}1","x /* y","XCOMM z","XCOMM z","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","*/ after","# x","/* c {{{ */","// d {{{","x */ y","int main() {","# x","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","XCOMM z","x */ y","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","- item","% p","// foo","foo // bar","% p","*/ after","/*","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x */ y"," */","> q","\t# tab","- item","","/* c {{{ */","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","-- c"," * b","/* a","\t# tab"," * b","/*","  // bar","/*","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","-- c","// foo","XCOMM z","foo // bar","b }}}","\t# tab","a {{{","// foo","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","\t# tab","-- c","/* c {{{ */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p"," * b","-- c","x */ y","// d {{{","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","x /* y */","/* c {{{ */","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","/*","> q","e }}}1","x /* y */","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","a {{{","XCOMM z","","- item","  // bar","// d {{{","/* c {{{ */","","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","int main() {","e }}}1","/* c {{{ */","// foo","XCOMM z",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["e }}}1","/* c {{{ */","/* a","> q","// d {{{"," * b","//","a {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// d {{{","e }}}1","/* c {{{ */","x /* y","\t# tab","// foo",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","# x","e }}}1","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","x /* y */","-- c","-- c","e }}}1","//","> q","a {{{","-- c","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","e }}}1","//","// d {{{","e }}}1"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","-- c","\t# tab","// d {{{","XCOMM z","/*","> q","# x","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p"," */","/*","int main() {"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","XCOMM z","/* c {{{ */","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","// foo","//","x /* y","e }}}1","*/ after"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","foo // bar","x /* y */","","// foo","//","foo // bar","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q"," * b","x /* y","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","\t# tab","// foo","x */ y","foo // bar","x /* y */","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["e }}}1","x /* y */","x */ y","/*","// d {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","// d {{{","x */ y","x /* y","","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","foo // bar","e }}}1","x */ y","\t# tab","/* c {{{ */","% p","> q"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","# x"," */","/*","plain",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","a {{{","- item","> q","// foo","/*","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [""," * b"," */","x /* y","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","x /* y","e }}}1","foo // bar","- item","\t# tab","/*","x /* y */","e }}}1","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* c {{{ */","\t# tab","b }}}","\t# tab","% p"," */","foo // bar","int main() {"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","/* c {{{ */","// d {{{","x */ y","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","/*","//","b }}}"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y */","plain","% p","/*","/* a","> q","> q","","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */"," * b","/* c {{{ */","b }}}","e }}}1","XCOMM z","/* a","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","a {{{","/* c {{{ */","  // bar","//","# x","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","//","b }}}","*/ after"," */","# x","// foo","# x","// foo"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","% p","// foo","XCOMM z","a {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","> q","b }}}","// d {{{","","a {{{","/* c {{{ */","b }}}","  // bar","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","% p","int main() {","e }}}1","XCOMM z"," */","// d {{{","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","\t# tab","XCOMM z","# x","% p","x */ y","% p","","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","# x","/* a","e }}}1"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","x */ y","*/ after"," */","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","//","-- c","x */ y","% p","/* c {{{ */","// d {{{","foo // bar","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","// d {{{","- item"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","e }}}1","*/ after","plain","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","x /* y","","plain","foo // bar","// foo","*/ after","/* c {{{ */","\t# tab"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [""," * b","/* a","- item","/*","e }}}1","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* c {{{ */","% p","//","// foo","> q","// foo","e }}}1"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","","> q","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* c {{{ */","-- c","a {{{","// foo","/* a","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","int main() {","// d {{{","XCOMM z"," */","a {{{","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","-- c","\t# tab","x */ y","-- c","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","","  // bar","# x","x */ y","x /* y */","> q","  // bar","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","XCOMM z","/*","// foo"," */","// d {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","> q","int main() {","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","x /* y */","foo // bar","/* c {{{ */","// foo","-- c","  // bar","foo // bar","/* c {{{ */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","x */ y","\t# tab","-- c","// foo","b }}}","","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","x /* y","# x","% p","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y */","//","- item","// foo","/* a","x /* y */","foo // bar"," */","b }}}","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* c {{{ */","plain","% p","x /* y */","-- c","foo // bar","// d {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","- item","% p","*/ after","// d {{{","int main() {","e }}}1","int main() {","int main() {","/* c {{{ */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","% p","x /* y */","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","  // bar","\t# tab","x /* y */","- item","x /* y","/* c {{{ */"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","- item","- item"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y */","# x","- item"," * b","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","//","x /* y"," * b","//","x */ y","/* a","// d {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","plain","% p","/*"," */","- item","b }}}","/*","x */ y","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","*/ after","a {{{","  // bar","","x /* y */","XCOMM z","a {{{","  // bar","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","\t# tab","*/ after","*/ after","plain","//","int main() {","// foo","XCOMM z","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","\t# tab","","a {{{","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","a {{{","-- c","*/ after","e }}}1","e }}}1"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// d {{{","\t# tab","XCOMM z"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["e }}}1","// d {{{","# x","","plain","// foo","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","XCOMM z","x /* y","b }}}","> q","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","  // bar","foo // bar","// d {{{","x */ y","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","x */ y","foo // bar","// foo","// foo","// d {{{"," * b","/* c {{{ */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b",""," * b","% p","a {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item"," * b","","int main() {","/* c {{{ */","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// d {{{","// foo","# x","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","# x","> q","plain","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","% p","# x","/*","int main() {","x /* y */","# x","# x","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","-- c","int main() {","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","*/ after","// d {{{","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","# x","x */ y","b }}}","plain","//","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {"," */","// d {{{","x /* y","// foo","x /* y","\t# tab","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","  // bar","- item","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x */ y","- item","XCOMM z","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","x /* y */","-- c","-- c","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","% p","- item","",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","x */ y","b }}}","a {{{","- item","/* c {{{ */","/* a","x /* y */","a {{{","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after"," * b","// foo","a {{{","/*","int main() {"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","/*","# x","/* a","> q","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","e }}}1","// foo","- item","int main() {"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","foo // bar","// foo","-- c"," * b","/* a","b }}}","int main() {"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","plain","XCOMM z","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["e }}}1","# x","a {{{","  // bar"," * b"," * b","","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* c {{{ */","// foo","// d {{{","% p","\t# tab","e }}}1","","/* a","/* a","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","*/ after","//","> q","x /* y */","// foo"," * b","*/ after","*/ after","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {"," * b","plain","// d {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q"," */"," */","> q","/* c {{{ */","# x","x /* y */","b }}}"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","\t# tab","/* c {{{ */","XCOMM z","\t# tab","*/ after","// d {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","a {{{","x /* y","/*","// d {{{"," * b","# x","*/ after","\t# tab","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y */"," * b","","/*","XCOMM z","- item","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","// foo","- item","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","plain","x /* y */","e }}}1","- item"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y */","# x","- item"," */","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo"," * b","foo // bar","/* a","x /* y","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","x */ y","% p","/*","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","","e }}}1","// d {{{","-- c","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","XCOMM z","/* c {{{ */","/* a","// foo","// d {{{",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","//","x /* y */","\t# tab","b }}}"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","x /* y */","- item","foo // bar"," * b","e }}}1"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["e }}}1","-- c","- item","/* c {{{ */","plain","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","a {{{","x */ y","/* c {{{ */","","e }}}1","*/ after","/*","/* c {{{ */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// d {{{","e }}}1","x */ y","plain","-- c","a {{{","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t# tab","*/ after","foo // bar","  // bar","*/ after","> q","e }}}1","a {{{","int main() {","b }}}"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","b }}}"," * b","# x","foo // bar","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","/*","\t# tab","b }}}","*/ after","\t# tab","b }}}"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","//","  // bar","x /* y */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","int main() {","plain","XCOMM z","e }}}1"," * b","// d {{{","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* c {{{ */","  // bar","# x","plain","XCOMM z","b }}}","a {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","x */ y","*/ after","% p","  // bar","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// d {{{","int main() {","XCOMM z","int main() {","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","XCOMM z","\t# tab","// d {{{","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","x /* y */","// foo","x */ y","> q","","// d {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","x */ y","/* a","% p","e }}}1"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","*/ after","  // bar","/* a","","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","x /* y */","% p","  // bar","% p","/*","// d {{{","foo // bar","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y */","# x","// d {{{","foo // bar","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","b }}}","//","x /* y */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","x */ y","//","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","/* c {{{ */","int main() {","/*","","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","  // bar"," */","int main() {","/*","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p"," * b","x */ y","x */ y"," * b","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","a {{{","","e }}}1","foo // bar","% p","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","/* a","b }}}","b }}}","b }}}","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","a {{{"," */","a {{{","*/ after","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","/*","//","//","/*","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","foo // bar"," */","","XCOMM z","// d {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// d {{{","e }}}1","//","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","  // bar","XCOMM z","  // bar","/*","-- c","x /* y","\t# tab","/* c {{{ */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","//","% p","\t# tab","  // bar","x /* y","/* a","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","// foo","// foo","plain","\t# tab"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","b }}}","% p","XCOMM z","*/ after","> q","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t# tab","plain","# x","/* a","x */ y","e }}}1"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [""," * b","x */ y","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y */","% p","  // bar","- item","","foo // bar","> q","// d {{{","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p"," * b","-- c","/* a","> q","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t# tab","","% p"," * b","b }}}","- item","# x","/* c {{{ */","- item","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* c {{{ */","\t# tab","e }}}1","a {{{","b }}}","b }}}","foo // bar","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","- item","- item","e }}}1","> q","e }}}1","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x */ y","> q"," */","/* a","/* c {{{ */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","x /* y","/*"," * b","plain","XCOMM z","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","a {{{","/*","// d {{{","> q","/*","\t# tab","/* c {{{ */","// foo"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","plain","plain","e }}}1","a {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t# tab","foo // bar","/*","# x","  // bar","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","\t# tab","-- c","-- c","% p","*/ after","e }}}1"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","# x","- item","*/ after","# x","// d {{{","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//"," * b","// foo","/* c {{{ */","","  // bar"," * b","> q","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","# x","","/* c {{{ */","foo // bar","e }}}1","// d {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t# tab","/*","//","-- c","\t# tab","/* c {{{ */","  // bar"," * b","*/ after","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","/*","foo // bar","e }}}1","% p","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* c {{{ */","/* a","# x","// foo","/* c {{{ */","x /* y","XCOMM z","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","- item","> q","plain","int main() {","plain","/* c {{{ */","x /* y */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","int main() {","- item","x */ y","x /* y */","int main() {","x */ y","","  // bar"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* c {{{ */","- item"," */"," */","\t# tab","e }}}1"," * b","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","XCOMM z","x /* y */","// d {{{","// d {{{","foo // bar","x /* y","// d {{{","b }}}"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","# x","/* c {{{ */","int main() {"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","- item","/* c {{{ */","-- c","\t# tab","// d {{{","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","","plain","","/*","int main() {"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","-- c","plain","b }}}","> q","foo // bar","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z"," * b","x /* y","plain"," * b","a {{{","\t# tab","/*","/* c {{{ */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","x /* y */","/* a"," * b","// d {{{","","/* a","","/* c {{{ */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","foo // bar","b }}}"," */","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b"," */","-- c","\t# tab","x /* y","// d {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after"," * b","plain","-- c"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","foo // bar","-- c","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","a {{{","// foo","x /* y","XCOMM z","*/ after","> q","plain","/*","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","x /* y","% p","XCOMM z","a {{{","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","*/ after","/* c {{{ */","foo // bar","// d {{{","-- c","/* a","XCOMM z","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","  // bar"," * b","a {{{","a {{{","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","/* c {{{ */","# x","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","//"," * b","x /* y","  // bar","//","// d {{{","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","foo // bar","b }}}","b }}}","/* c {{{ */","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x */ y","x */ y","\t# tab","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","x /* y */","% p","/* c {{{ */","/*","- item"," */","// foo","/* c {{{ */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","//","e }}}1","e }}}1","% p"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","# x","int main() {","% p","x */ y","","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x */ y"," */","a {{{"," * b","> q","x /* y */"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar"," * b","  // bar","b }}}","-- c","foo // bar","> q","  // bar","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","// foo","x */ y"," */","b }}}"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","# x","x */ y","> q","/* a","-- c","x /* y","/* c {{{ */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","x /* y */","*/ after","a {{{","x */ y","XCOMM z"," * b","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// d {{{","\t# tab","-- c","- item"," * b","//","XCOMM z","  // bar","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","foo // bar","plain","/*","# x","plain","# x"," */"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","e }}}1","*/ after","% p","/* a","b }}}","% p","//","- item"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","x */ y","b }}}","x */ y","-- c","/*","-- c","/* c {{{ */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","/* a","x */ y","-- c","int main() {","x /* y","x /* y","","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","/*","int main() {","/* c {{{ */","# x","\t# tab","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","e }}}1","  // bar","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","/*","foo // bar","foo // bar"," */","-- c","- item","# x","/* c {{{ */","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","// d {{{","","x */ y","x /* y","\t# tab","/* a","// d {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x */ y","/*","# x","*/ after","foo // bar","int main() {","b }}}","e }}}1"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","XCOMM z"," */","","  // bar","foo // bar","","- item",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","*/ after","b }}}","int main() {"," * b","/* c {{{ */","% p"," */","b }}}","x /* y */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","XCOMM z","-- c","x */ y","-- c","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","*/ after","foo // bar","e }}}1","/*","// d {{{","// foo","int main() {","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["e }}}1","  // bar","/* a","e }}}1"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","// foo","% p","e }}}1","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x */ y","foo // bar","XCOMM z","a {{{","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","plain"," * b","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","\t# tab","b }}}","b }}}","plain","e }}}1"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","  // bar","x */ y","plain","\t# tab","// foo","","- item","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","/* a","XCOMM z"," * b","# x","XCOMM z",""," */"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// d {{{","XCOMM z","/*","a {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","x /* y */"," */","// foo","\t# tab","foo // bar","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","//","plain","\t# tab","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","x /* y","  // bar","plain"," */","// d {{{","//","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","> q","-- c","//"," */","b }}}"," * b","int main() {"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* c {{{ */","/* c {{{ */","/*","/* a","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","","\t# tab","","","  // bar","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}"," */","foo // bar","x */ y","foo // bar","- item","//","x */ y","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","  // bar","/* a","# x","","","/* c {{{ */","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","e }}}1","foo // bar","# x"," */",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["e }}}1","XCOMM z","/* c {{{ */","// foo","int main() {"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// d {{{","  // bar","a {{{","e }}}1","% p","x /* y */"," */","> q","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","/* c {{{ */","XCOMM z","a {{{","a {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","a {{{","/* a","//"," */","foo // bar","-- c","int main() {","e }}}1","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","// d {{{","> q","  // bar","b }}}","/* c {{{ */","/*","foo // bar","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x"," */","- item"," */","x /* y */","x /* y */","// d {{{","e }}}1","XCOMM z","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t# tab","% p","","-- c","plain","// foo","/*","> q","","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","/*"," */","x /* y","\t# tab","  // bar","e }}}1","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","  // bar","% p","# x","x /* y */","plain","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","int main() {","x /* y */","// d {{{","x /* y","/*","/* a","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","  // bar","/* a","/*","foo // bar","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x */ y","/* a","XCOMM z","# x","e }}}1","int main() {","int main() {","\t# tab","# x","int main() {"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","  // bar","foo // bar","b }}}","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item"," * b","e }}}1","//","x /* y","int main() {","> q","b }}}","/* c {{{ */","e }}}1"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","int main() {","XCOMM z"," * b","plain","","x /* y","/* c {{{ */","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","a {{{","  // bar","  // bar","//","foo // bar","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* c {{{ */","\t# tab","XCOMM z","# x","b }}}","\t# tab",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","// d {{{","e }}}1","/* a","foo // bar","x /* y","> q","-- c","// foo","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}"," */","x /* y","- item","/* a","x /* y */","/* a","x /* y */","b }}}"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* c {{{ */","/* a","  // bar","x /* y */","plain","# x","","x */ y","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","plain","% p","\t# tab","x */ y","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","-- c","\t# tab","-- c","","\t# tab","//","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","// foo","x */ y","/* a","-- c","% p","\t# tab"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","plain","  // bar","  // bar","/* a"," */","*/ after","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["e }}}1","  // bar","plain","// foo","b }}}","- item","- item","*/ after","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","x /* y","% p","b }}}"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","x /* y","> q","x */ y","/*","// d {{{","plain","x */ y","/* c {{{ */","a {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","XCOMM z","/* c {{{ */","plain","% p","-- c","//"," */","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","# x","/* a","// d {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","// d {{{","int main() {","","  // bar","- item","  // bar","int main() {","/* c {{{ */","// d {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t# tab","b }}}"," */","x /* y */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y */","x /* y */","// foo"," */","int main() {"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","plain","- item","% p","e }}}1","/*","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","plain","\t# tab","# x","// d {{{","-- c","# x","/*","*/ after"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","-- c","\t# tab","plain","e }}}1","x /* y */"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","*/ after","- item","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* c {{{ */","b }}}","x */ y","plain","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","","x /* y","- item","  // bar","int main() {"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","// foo","","XCOMM z","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* c {{{ */"," */","# x","// foo","b }}}","// foo","*/ after","- item","e }}}1","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","> q","plain","x */ y","","  // bar","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// d {{{","int main() {","a {{{","/* a","//","  // bar","\t# tab"," */","a {{{","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","x */ y","- item","e }}}1","x /* y","% p","a {{{","int main() {"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","a {{{","x /* y */"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","/* c {{{ */","//","- item","  // bar","foo // bar","// foo","//","b }}}","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","x */ y","-- c","// d {{{","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","e }}}1","//","x */ y","b }}}","/*","\t# tab","int main() {","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","foo // bar","/* a","> q","","/* a"," */","\t# tab","b }}}","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["e }}}1","  // bar","// foo","int main() {","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t# tab"," */"," */","x /* y","e }}}1","/*"," * b","% p","% p","/* c {{{ */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// d {{{","x /* y */"," */","-- c","  // bar"," * b"," * b","// foo","int main() {","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","- item"," * b","b }}}","% p","*/ after","XCOMM z","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","x /* y */","//","/* c {{{ */"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","/*","- item","*/ after","// foo","//","*/ after","# x","// foo","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","XCOMM z","# x","","// foo","\t# tab","/*","// foo","- item","/* c {{{ */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","b }}}","","- item","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","// foo","x /* y */","% p","b }}}","int main() {"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","foo // bar"," */","  // bar","/* a","//","/*","# x"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","/* a","-- c","// d {{{","// d {{{","a {{{","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","/*","x */ y","int main() {","# x","\t# tab","% p","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","e }}}1","*/ after","int main() {"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","XCOMM z","","- item","XCOMM z","// foo","x */ y","a {{{","b }}}","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","  // bar","- item","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","foo // bar","/* a","x /* y */","  // bar","- item","- item"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","e }}}1","x /* y","- item","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* c {{{ */","e }}}1"," */","a {{{","# x","x */ y","x /* y","/*"," * b",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","x /* y */","x /* y","\t# tab"," * b","# x","a {{{","a {{{","b }}}","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","b }}}","/* c {{{ */","/* a","/* a","b }}}"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","% p","- item","a {{{","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y */","/* c {{{ */","a {{{","- item","b }}}"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","  // bar","e }}}1","/*","x /* y */","/* c {{{ */","- item","/* a","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["e }}}1","XCOMM z","*/ after","> q","  // bar","/*","","- item","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","/*","x /* y */","foo // bar"," */","//","-- c","b }}}",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","*/ after","/* c {{{ */","x /* y */",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","  // bar","// foo","a {{{","x /* y */","plain","x /* y */","/* a","a {{{","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y */","x /* y */","// d {{{","int main() {","\t# tab","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q"," * b"," */","a {{{",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","-- c","x */ y","//","x */ y","x /* y */"," */","> q","/* a","b }}}"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","/* a","plain","# x","/*","foo // bar","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","% p"," * b","*/ after","  // bar","int main() {","/*","a {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","% p","a {{{","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","/*","\t# tab","e }}}1"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","","> q","x /* y */","// d {{{","\t# tab","/* c {{{ */","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","XCOMM z","plain","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t# tab","XCOMM z","x /* y","","int main() {","  // bar","  // bar","b }}}","b }}}","x /* y */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","  // bar","plain","/* c {{{ */","/* a","> q","  // bar","x /* y */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","x /* y */","/* a","> q","XCOMM z","b }}}","// foo","int main() {","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","// foo","//","/* c {{{ */","x */ y","x /* y","x /* y","  // bar","% p","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","/*","int main() {","> q","e }}}1"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t# tab","-- c","/* c {{{ */","x */ y","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t# tab","b }}}","% p"," */","int main() {"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["e }}}1","# x","a {{{","x /* y","/* a","XCOMM z","-- c","/* c {{{ */","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","*/ after","x /* y","XCOMM z","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","XCOMM z","//"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","// d {{{","x */ y","*/ after","- item","b }}}","x /* y"," * b","x /* y */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","-- c","*/ after","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y */"," */","","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","plain","// d {{{","a {{{",""," */","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","","x /* y */","//","% p","e }}}1","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","int main() {","// foo","/* a","e }}}1"," */","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y */","/* a"," * b","% p","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","-- c","plain","a {{{","x /* y */","- item","plain","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y */","x /* y */","> q","*/ after","/*","// foo","e }}}1","  // bar","-- c"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","b }}}","  // bar","-- c","/*","\t# tab","a {{{","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["e }}}1","/* a","x /* y */","- item","int main() {","b }}}","e }}}1","plain","int main() {"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","a {{{","% p","plain"," * b","//","- item"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","e }}}1","x */ y","x */ y","x /* y */","// d {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","/*","/*","/*","//","XCOMM z","x /* y","int main() {","foo // bar",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y */","e }}}1","// d {{{"," * b","// d {{{","x /* y */","/* a","b }}}","e }}}1"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x */ y","/* c {{{ */","-- c","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","a {{{","e }}}1","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","/* c {{{ */","> q","foo // bar","*/ after","# x","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","x /* y","-- c","> q","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","// d {{{","% p","x /* y */","% p","plain","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","\t# tab","plain","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","- item","int main() {","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","plain","# x","//","e }}}1","/*","-- c","*/ after","b }}}","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","a {{{","// foo","/* a"," * b","x /* y */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","// foo",""," * b","","# x","b }}}"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","x /* y */","\t# tab","/* c {{{ */","plain","a {{{","/*","/* a","x /* y */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","XCOMM z","//"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","plain","  // bar","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t# tab","/*","*/ after","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","/*","*/ after","*/ after","// foo","x /* y */","> q","x /* y */","/* a","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x */ y","e }}}1","> q","e }}}1","*/ after","b }}}","- item","a {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","x */ y","","foo // bar","x /* y","% p","% p","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","a {{{"," * b","plain","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","x /* y */","/*","int main() {","> q","- item","e }}}1","// foo","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["e }}}1","foo // bar","x /* y */","plain","e }}}1","XCOMM z","/*","XCOMM z","/* c {{{ */","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c"," * b","foo // bar","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","// foo","/* a","x /* y */","a {{{","/* c {{{ */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","foo // bar","*/ after","x /* y",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","*/ after"," * b","e }}}1"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","-- c"," */","e }}}1","*/ after","-- c","//","# x","x /* y */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","x /* y */"," */","e }}}1","x /* y","e }}}1"," * b","- item","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","x */ y","/* c {{{ */"," * b","- item"," */","","","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* c {{{ */","//","","e }}}1","","/* a","// d {{{","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","// foo","// foo","foo // bar","b }}}"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y */","*/ after","/* a","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","b }}}",""," * b","/* a","plain","b }}}"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// d {{{","int main() {"," */","/*","  // bar","# x","  // bar","- item"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","# x","> q","e }}}1","/* c {{{ */","// d {{{","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","foo // bar","x /* y */",""," */","int main() {","x /* y","b }}}","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","XCOMM z","- item","x /* y","  // bar","# x","foo // bar","b }}}","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","XCOMM z","/* c {{{ */","x /* y","x /* y","x /* y */","//","// foo","/*","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","x /* y */","a {{{","*/ after","foo // bar"," */","plain","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a"," * b","b }}}"," */","foo // bar","XCOMM z","plain","  // bar","/* c {{{ */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","x */ y"," * b","> q","x */ y","x /* y","% p","/* a","plain","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","a {{{","- item"," */","/*","  // bar","int main() {","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","b }}}","*/ after","//","/* a","\t# tab","// d {{{","- item","//","// d {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","e }}}1","x /* y */","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","a {{{"," */","","plain","plain","/* c {{{ */","-- c","foo // bar","x /* y */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","*/ after","> q"," */","plain","-- c","// foo","XCOMM z","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","e }}}1"," */","x /* y","plain","e }}}1","  // bar","x /* y","plain","int main() {"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","/* c {{{ */","/* c {{{ */","/*","a {{{","x */ y","","# x","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","x /* y */","// d {{{","e }}}1","plain","% p","b }}}"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","*/ after","e }}}1","int main() {"," */","% p","> q","b }}}","x /* y","e }}}1"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","> q","> q","% p","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* c {{{ */","- item","/* a","b }}}","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","> q","// foo","/* a","x /* y */","","x /* y","a {{{","-- c","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","XCOMM z","b }}}","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x */ y"," */","\t# tab","e }}}1","# x","e }}}1","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x */ y","foo // bar","// d {{{","% p","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["e }}}1","// d {{{"," * b","# x","# x","-- c","int main() {","int main() {","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* c {{{ */"," */","/*","plain","/* c {{{ */","// d {{{","/*","x /* y */","","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y */","x /* y */","-- c","","  // bar","// d {{{","// foo","//","XCOMM z","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","x */ y","","/* c {{{ */","  // bar","//","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","/* c {{{ */","/* c {{{ */","x /* y */","// d {{{"," */","\t# tab","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {"," */","a {{{","x */ y","//","- item","plain","/* a","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","/* c {{{ */","/* c {{{ */","/*"," * b","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","  // bar","plain","x /* y","x /* y */","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","b }}}","% p","> q","plain","/*","% p","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","// foo","e }}}1","int main() {","/* c {{{ */","> q","x */ y","- item","x /* y","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x */ y","- item","// d {{{","/* c {{{ */","a {{{","plain","# x","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","a {{{","int main() {","XCOMM z","x */ y","/* a","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","x /* y","//","/* c {{{ */","% p","","/* a","-- c","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","b }}}","foo // bar","x /* y","x /* y */","x */ y","plain","x /* y */"," * b","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{"," * b","x /* y */","// d {{{","- item","x */ y","/* c {{{ */"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","# x","// foo","plain","\t# tab","a {{{"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","/* c {{{ */","b }}}","int main() {","/* c {{{ */","foo // bar","/* a","x /* y */","x */ y","x /* y */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","//","a {{{","# x","/* a","/* a","  // bar","int main() {","e }}}1"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","// d {{{","int main() {","XCOMM z","- item","\t# tab","// d {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","- item","b }}}","x */ y","XCOMM z","","b }}}","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain"," */","b }}}","x /* y","x */ y","XCOMM z","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","x /* y */","/* a","/* c {{{ */"," */","b }}}"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","# x","int main() {","plain","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","  // bar","x */ y","% p","/*","*/ after","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","> q","% p","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// d {{{","foo // bar","foo // bar","x /* y","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","/*","% p","> q","x */ y","foo // bar","# x","% p","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","*/ after","plain","- item","e }}}1","// foo","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// d {{{","foo // bar","x /* y"," * b","foo // bar","\t# tab","b }}}","XCOMM z","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","% p","*/ after","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","  // bar","","XCOMM z","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","plain","//","a {{{","//","x /* y","a {{{","  // bar"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","> q","/* a","a {{{","> q","b }}}","% p"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","// d {{{","plain","-- c","// d {{{","x /* y","b }}}","  // bar","b }}}","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","//","// foo","x /* y */","x /* y */","e }}}1","plain","","/* a","x /* y */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","  // bar"," */","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","/* c {{{ */","// d {{{","XCOMM z","*/ after","/*","> q","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","x /* y */","/*","e }}}1","a {{{","int main() {"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","*/ after","  // bar","int main() {","  // bar","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x */ y","*/ after","  // bar","- item","/* c {{{ */","> q","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {"," * b","// foo","x /* y */","x */ y","int main() {","int main() {","-- c","/* c {{{ */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","-- c","//","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","\t# tab","# x","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["e }}}1","> q","*/ after","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","//","//","/* a","-- c",""," * b"," */","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","// d {{{","// d {{{","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","x /* y","  // bar","/* a","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar"," * b","XCOMM z","x */ y","> q","e }}}1","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","  // bar","b }}}","-- c","> q","# x","- item","a {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["e }}}1","// d {{{","  // bar","\t# tab","\t# tab","  // bar","//","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","x /* y */","% p"," */","// d {{{","*/ after"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","x */ y","\t# tab","/* c {{{ */"," */","*/ after","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x */ y","plain","/* a","-- c"," * b","> q","plain","x /* y"," */","// d {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","a {{{","*/ after","/* c {{{ */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","int main() {","> q","e }}}1","plain","  // bar","plain","\t# tab","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","x /* y","% p","plain","// foo","x */ y","> q","e }}}1","/* c {{{ */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","// d {{{","plain","/* c {{{ */","XCOMM z","# x","// d {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","int main() {","-- c","/*","x /* y */","XCOMM z",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","// foo","\t# tab","x /* y */","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","- item","//","// d {{{","x /* y */","% p","/*","# x","//","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x */ y","// foo","a {{{","XCOMM z","int main() {","a {{{","a {{{"," */","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","// d {{{"," * b","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","XCOMM z","- item","e }}}1"," * b","/* a","/* c {{{ */","/* c {{{ */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","int main() {","% p","e }}}1","//","- item","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","/* a","% p","x /* y */","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","a {{{","a {{{","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","% p","x */ y","//","","","e }}}1"," * b","x /* y */","x /* y */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y */","x /* y */","//","x /* y","> q","\t# tab","/* c {{{ */","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","plain","int main() {","# x","x /* y */","e }}}1","- item","x */ y","  // bar","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","% p","*/ after","// d {{{","XCOMM z","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","> q","# x","x /* y","// foo","//"," * b","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","x */ y","x /* y */","-- c","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","foo // bar","e }}}1","//","XCOMM z","b }}}","- item","XCOMM z","// foo",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","XCOMM z","// foo","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","e }}}1","// foo","foo // bar","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","\t# tab","x /* y */","foo // bar","b }}}","//","x /* y */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","/*","/* a","// foo"," */","e }}}1"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","\t# tab","/*","x /* y","e }}}1","% p","b }}}","  // bar","foo // bar","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// d {{{","/*"," * b"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","x /* y","//","","a {{{","plain","-- c","# x","x /* y","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y */","int main() {","plain","# x","a {{{","//","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","e }}}1","\t# tab","XCOMM z","","a {{{","  // bar","b }}}"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x */ y","-- c","/* a","  // bar","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x */ y","XCOMM z","// d {{{"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","int main() {","> q","//","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y */","e }}}1","a {{{","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {"," * b","x */ y"," */","a {{{"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","-- c","*/ after","  // bar",""," * b","% p","// d {{{","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* c {{{ */","/* c {{{ */","//","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","plain","*/ after","// d {{{","/* c {{{ */","# x","plain"," */","/* c {{{ */","// d {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//"," */","/* c {{{ */","e }}}1","> q","","e }}}1"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","> q","int main() {","  // bar","*/ after","% p","a {{{","\t# tab","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","//","XCOMM z","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","x /* y */","x /* y */","x /* y */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p"," * b"," */","// d {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// d {{{","*/ after","// foo","# x","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","- item","foo // bar","-- c"," */","/* c {{{ */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","  // bar","a {{{","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","% p","foo // bar","\t# tab","-- c","/* c {{{ */","/*","/* c {{{ */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","% p","// foo","% p","// foo","int main() {",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","foo // bar","/* a","x /* y */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","  // bar","// d {{{","/*","x /* y","//","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","\t# tab","b }}}"," */","XCOMM z","/* c {{{ */","","x */ y","- item","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y */","# x","XCOMM z","/*","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","//","/*","","foo // bar","# x","x /* y",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","\t# tab","/* a","/* c {{{ */","*/ after","/* c {{{ */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","> q","foo // bar","// foo","> q","-- c","/* c {{{ */","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","- item","> q","*/ after","// foo","/* a","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","/*","//","// foo","# x"," * b","// foo","b }}}","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x */ y"," * b","int main() {","","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","plain"," */","b }}}","int main() {","# x","# x","// d {{{","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","\t# tab","","/* a","XCOMM z","int main() {",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","b }}}","a {{{","# x","x /* y */","a {{{",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","// d {{{"," * b","//","","x /* y"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","-- c"," * b","b }}}","/* c {{{ */","- item","x */ y","x /* y */","> q","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","\t# tab","x */ y","//","  // bar","e }}}1","\t# tab","x /* y */","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","b }}}","x /* y","e }}}1","*/ after","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{"," * b","x /* y */","a {{{","/* a","> q","XCOMM z","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","int main() {","// d {{{","/* a","// d {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","x */ y","x /* y","e }}}1","- item","# x","// foo","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","//","  // bar","/* c {{{ */","","plain","> q","*/ after","// d {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","/*","XCOMM z","/*","/*","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","/*","-- c","- item","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","e }}}1","/* c {{{ */","- item","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","a {{{","b }}}","/*","plain","b }}}","/* c {{{ */","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","x */ y","int main() {","e }}}1","> q","","\t# tab","x /* y */"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","a {{{","  // bar","- item","int main() {","% p","x /* y */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*"," */","/* c {{{ */"," */"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [""," * b","int main() {","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","- item","\t# tab","\t# tab","a {{{","a {{{"," */","# x","/* c {{{ */","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* c {{{ */","x /* y","> q","x /* y */","- item","\t# tab","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","# x","/*","plain","/* c {{{ */","> q","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","  // bar","  // bar","// foo","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","\t# tab","e }}}1","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","foo // bar","  // bar","foo // bar","x /* y */","% p","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","/*"," * b","- item","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","// d {{{","> q","- item","b }}}","-- c","\t# tab","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","x /* y */","x */ y","// foo","b }}}","/* c {{{ */","x /* y */","b }}}"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","/* a","% p","//","XCOMM z","x /* y */","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","*/ after","- item","*/ after","/* c {{{ */","\t# tab","x */ y","% p","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","-- c","- item"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x */ y","x */ y","","e }}}1","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","int main() {","//","// foo","plain","int main() {","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","-- c","> q","b }}}"," * b",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["e }}}1","x /* y","x */ y","// d {{{","b }}}"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","foo // bar","XCOMM z"," * b","  // bar","e }}}1","int main() {","-- c","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","% p","b }}}","- item","x /* y */","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y */","x */ y","*/ after","/* c {{{ */","b }}}","b }}}","b }}}"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","/* a","b }}}"," * b","a {{{","// foo"," */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","x /* y","XCOMM z","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","% p","\t# tab","x */ y","int main() {","foo // bar","// d {{{",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","//","plain","x */ y","/*","b }}}","- item","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","x /* y */","*/ after","",""," */","\t# tab","XCOMM z","// d {{{","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","\t# tab"," */","# x","a {{{","b }}}","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","> q","/* c {{{ */","% p","foo // bar","a {{{"," * b","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t# tab","/*","  // bar","b }}}","//","-- c","> q","e }}}1"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","x /* y","  // bar","b }}}","*/ after","- item","-- c","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","x */ y","foo // bar","-- c","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q"," * b","e }}}1","// foo","e }}}1","x /* y","\t# tab","-- c","//","b }}}"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","int main() {"," */","x /* y */","-- c","x /* y */","XCOMM z","% p","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","x /* y */","/* c {{{ */","> q","foo // bar","","> q","x /* y */","x */ y","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","\t# tab"," */"," * b","*/ after","e }}}1","> q","// d {{{","  // bar","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","// d {{{","x /* y","% p","","/* a","- item"," * b","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","/* c {{{ */","/* c {{{ */"," */","b }}}","a {{{"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","x /* y","a {{{","x /* y"," */","- item","-- c","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","XCOMM z","/* c {{{ */","> q"," */","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["e }}}1","/* c {{{ */","  // bar","x /* y","  // bar","e }}}1","x */ y","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}"," * b","x /* y","foo // bar","// d {{{","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t# tab","plain","x */ y","- item","a {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","/* a","x */ y","// foo","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*"," * b","> q","  // bar","int main() {","/* a","x /* y","/* a","a {{{","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["e }}}1","# x","XCOMM z","  // bar","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// d {{{","b }}}","/*","plain","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","# x"," * b","","/*"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","a {{{","","/* a","int main() {","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","% p","e }}}1"," */","//"," * b","// d {{{","foo // bar","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y */","a {{{","# x","plain","*/ after","a {{{","e }}}1"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","XCOMM z","% p","/*","\t# tab","x */ y","e }}}1","/*","x /* y */","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z"," * b","//","int main() {","e }}}1","// foo"," * b"," * b","- item","// d {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","# x","e }}}1","/* c {{{ */","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","\t# tab","% p","% p","-- c","//","e }}}1","- item","// foo","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","plain","int main() {","// foo","% p","int main() {","//","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","x /* y","plain"," */","# x","/*","","/* c {{{ */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","\t# tab","x /* y","  // bar","# x","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","XCOMM z","# x","- item","\t# tab","// d {{{","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","foo // bar","x */ y","/* c {{{ */","x /* y */","plain","b }}}","> q","plain","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","> q","/*","XCOMM z","*/ after","x */ y","","\t# tab","b }}}"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","/* c {{{ */","// d {{{"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","b }}}","/*","b }}}","","/* a","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x */ y","XCOMM z","/* c {{{ */","/* a","> q","x */ y","// d {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","x /* y */","","x */ y","*/ after","plain","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","","int main() {"," * b","x /* y","plain","x /* y */","/*","-- c","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","//","# x","-- c","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","/* c {{{ */","- item","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","plain"," * b","> q","x /* y","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","//","/* a","  // bar","*/ after","foo // bar","*/ after","/* c {{{ */","x */ y","int main() {"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","x /* y","","// foo"," * b","b }}}","//","*/ after","% p","e }}}1"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar"," * b","-- c","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x */ y","XCOMM z","","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","\t# tab"," * b"," */"," */","foo // bar","-- c","x /* y","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","b }}}","x */ y","> q","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","XCOMM z","int main() {","*/ after","- item","","/* a","*/ after","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","a {{{","XCOMM z","/*"," */","int main() {","-- c","a {{{","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","*/ after","-- c","foo // bar","int main() {"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["e }}}1","// foo","x /* y","// d {{{","-- c","a {{{","b }}}","% p"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","*/ after","/* a","# x","# x","% p","plain","b }}}","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","plain","XCOMM z","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","b }}}","- item","/* a","a {{{","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// d {{{","/* a","/*"," * b","  // bar","# x","b }}}","/*"," * b","x /* y */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after","foo // bar","x /* y","/*","b }}}","plain","  // bar","XCOMM z",""])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["e }}}1","// d {{{","-- c","b }}}","a {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t# tab","-- c","- item","# x","  // bar","% p","e }}}1","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","foo // bar","// foo"," * b","x */ y","// d {{{","% p","e }}}1","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// d {{{","x */ y","\t# tab","/* a","/* c {{{ */","% p","/* a","","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo"," */","foo // bar","# x","e }}}1","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","/* c {{{ */","//","\t# tab","// d {{{","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x */ y","","","","\t# tab","/*"," * b","/* c {{{ */","//","x /* y */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y */"," * b","// foo","b }}}"," */","// foo","int main() {","x */ y","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","foo // bar","// d {{{","a {{{","x /* y","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// d {{{","/*","//","a {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y */","x /* y */","  // bar","# x","XCOMM z","x /* y */","// d {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","x */ y","> q","// foo","\t# tab","XCOMM z","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","*/ after","b }}}","% p","","","b }}}"," */","// d {{{","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*","# x","/*"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a"," * b","\t# tab","b }}}","// foo","/* c {{{ */","*/ after","x */ y","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["*/ after"," */","e }}}1","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["e }}}1","% p","","","a {{{","x /* y */","e }}}1","// d {{{","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["- item","-- c","# x","//","","foo // bar","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","  // bar","x /* y */","int main() {","foo // bar","x /* y","- item","/*","plain","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","","% p","> q","/* a","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","% p","x */ y","% p","  // bar","x /* y */","x /* y","plain"," * b","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","> q","a {{{","x */ y","// foo","x /* y */","a {{{","/* c {{{ */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","- item","","// d {{{","b }}}","-- c","e }}}1","foo // bar","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","/*","e }}}1","/*","e }}}1"," * b","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","*/ after","foo // bar","foo // bar","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","","- item","a {{{","x /* y","// foo","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y */","int main() {","# x","\t# tab","// d {{{","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" */","// foo","  // bar","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","x /* y */","// foo","a {{{","","//","","/* a","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* a","> q","// foo","% p","x /* y */","/* a","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","a {{{","XCOMM z","x */ y"," * b","e }}}1","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","% p","/*","% p","*/ after","x /* y */","/* c {{{ */","# x"," * b","//"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x */ y","a {{{","plain","/* a","\t# tab","  // bar","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","# x","foo // bar","/* a","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","plain","","/* a","e }}}1","/* c {{{ */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, [" * b","/*","/*","a {{{","plain","*/ after"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","x */ y","\t# tab","int main() {","# x","XCOMM z","e }}}1","/* c {{{ */","x /* y */","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["foo // bar","  // bar","- item","b }}}","foo // bar","  // bar"," */","e }}}1"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","- item","% p","% p"," * b","x /* y */","*/ after","e }}}1","foo // bar","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","/*",""," * b","a {{{","","x /* y */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["e }}}1"," * b","//","b }}}","> q","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","// d {{{","-- c","/* c {{{ */","// foo","\t# tab","// foo","% p","% p","% p"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","\t# tab","// foo","\t# tab","e }}}1","x /* y */","/* a","  // bar","- item","// foo"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// foo","x */ y","","plain","*/ after","foo // bar","x /* y","// d {{{","\t# tab"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x /* y","> q","x /* y","b }}}","a {{{","// d {{{","int main() {"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["> q","x /* y */","// foo","-- c","# x","x /* y */","//","% p","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t# tab","x */ y"," */","> q","  // bar","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","e }}}1","x */ y","- item","XCOMM z"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["e }}}1","// foo","a {{{","/* c {{{ */","// foo","/* c {{{ */","# x","foo // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","\t# tab","foo // bar","a {{{","a {{{","b }}}"," * b","// foo","foo // bar","# x"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/* %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","/* a","# x","> q","// foo","x /* y */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/*"," * b"," */","*/ after","x /* y","/* a"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zf2j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","x /* y */"," */","- item"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["/* c {{{ */","// foo"," */","-- c","\t# tab","/* c {{{ */"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","- item","XCOMM z","  // bar","> q","XCOMM z","// d {{{","x */ y","a {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","/* a","foo // bar","// d {{{"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["XCOMM z","","x */ y","/* c {{{ */","a {{{","//","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"// %s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","b }}}","e }}}1","int main() {"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"b:#\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["% p","/*","a {{{","*/ after","/*","x */ y","plain"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x */ y","a {{{"," */","// foo","*/ after","  // bar"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["-- c","/*","\t# tab","plain"," */","> q","> q"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfl" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["//","\t# tab","e }}}1"," * b"," * b","plain","# x","XCOMM z","x */ y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"/*%s*/\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"://\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfgg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["e }}}1","% p","\t# tab","plain","e }}}1","-- c","b }}}","# x","b }}}"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"<!--%s-->\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"sr:/*,m: *,e: */\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","% p","x /* y */"," */","// d {{{","x /* y"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"#%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfap" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! V2jzf" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  // bar","/* c {{{ */","% p","x /* y */","a {{{","x */ y","% p"," * b"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\\\"%s\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2zF" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfG" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# x","//","x */ y","int main() {","> q"," * b","/* a","-- c"])
let g:r = []
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = \"\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &com = \"s1:/*,mb:*,ex:*/,://,b:#,:%,:XCOMM,n:>,fb:-,fb:•\"" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zfk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
