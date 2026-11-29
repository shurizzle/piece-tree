set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","\tindented","}","// comment {{{","    if (x) {","        y();","}","  text }}}","# hash","// comment {{{","\tindented"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 2,7s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x {{{1","    }","        y();","\tindented","b }}}","\tindented","    }","    if (x) {","z }}}2","  text }}}","        y();","   ","# hash","// comment {{{","a {{{","}","b }}}","        y();"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","","b }}}","    }","  # hash2","z }}}2","w }}}1","   ","# hash","b }}}","// comment {{{","y {{{2","}","w }}}1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 4,9s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tindented","y {{{2","\t\tdeeper","","\tindented","    }","","int main() {","// comment {{{","","y {{{2","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","   ","}","b }}}","        y();","// comment {{{","int main() {","}","z }}}2","\tindented","a {{{","    }","y {{{2","w }}}1","z }}}2","w }}}1","int main() {","   ","// comment {{{","    if (x) {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  text }}}","   ","   ","}","\tindented","    }","    }","a {{{","plain","}","plain","# hash","        y();","   ","a {{{","\tindented","w }}}1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["        y();","b }}}","# hash","a {{{","// comment {{{","# hash","  text }}}","z }}}2","# hash","\tindented","# hash","// comment {{{","int main() {","y {{{2","b }}}","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ","w }}}1","\tindented","a {{{","y {{{2","// comment {{{","y {{{2","\tindented","b }}}","\tindented","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"^#\"?\">2\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","x {{{1","x {{{1","\t\tdeeper","  text }}}","w }}}1","  text }}}","  text }}}","# hash","plain","  text }}}","  text }}}","b }}}","# hash","// comment {{{","w }}}1","   ","    }","    }","\tindented"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 3,5s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","        y();","}","w }}}1","        y();","  text }}}","    if (x) {","b }}}","z }}}2","  text }}}","y {{{2","w }}}1","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 10,12s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","    if (x) {","  # hash2","","","  # hash2","z }}}2","y {{{2","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t\tdeeper","\t\tdeeper","a {{{","w }}}1","a {{{","   ","w }}}1","# hash","","y {{{2","x {{{1","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","int main() {","        y();","","plain","a {{{","}","\t\tdeeper","a {{{","a {{{","    }","w }}}1","# hash","    if (x) {","b }}}","w }}}1","w }}}1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","z }}}2","    if (x) {","    if (x) {","  text }}}","# hash","w }}}1","   ","w }}}1","   ","  # hash2","","y {{{2","}","x {{{1","int main() {","plain","y {{{2","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = '0'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","# hash","    if (x) {","        y();","  # hash2","y {{{2","// comment {{{","}","\tindented","x {{{1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","a {{{","y {{{2","y {{{2","int main() {","    if (x) {","// comment {{{","z }}}2","z }}}2","        y();","\t\tdeeper","  text }}}","int main() {","    }","# hash","# hash","// comment {{{","   ","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 2,14s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","\tindented","y {{{2","x {{{1","y {{{2","# hash","x {{{1","b }}}","int main() {","\tindented","// comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ","plain","b }}}","w }}}1","b }}}","}","b }}}","","   ","    }","  text }}}","# hash","z }}}2","b }}}","","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 5,11s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  text }}}","b }}}","\tindented","int main() {","z }}}2","\tindented","w }}}1","y {{{2","    }","    }","\tindented","plain","\t\tdeeper","b }}}","int main() {","   ","z }}}2","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","x {{{1","        y();","  # hash2","int main() {","// comment {{{","  text }}}","        y();"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 3,8s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","    if (x) {","# hash","# hash","\tindented","plain","# hash","   ","","    }","a {{{","b }}}","# hash","","z }}}2","y {{{2","a {{{","  # hash2","\tindented","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","// comment {{{","   ","  # hash2","        y();","        y();","y {{{2","        y();","","\tindented","    }","  # hash2","    }","",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    }","plain","w }}}1","x {{{1","z }}}2","    }","    }","// comment {{{","   ","\t\tdeeper","a {{{","plain","    }","}","int main() {","w }}}1","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","x {{{1","b }}}","  # hash2","}","// comment {{{","# hash","int main() {","z }}}2","w }}}1","        y();","","# hash","z }}}2","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","   ","\t\tdeeper","z }}}2","   ","  text }}}","y {{{2","    if (x) {","a {{{","    }","int main() {","  # hash2","b }}}","w }}}1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","    if (x) {","    }","z }}}2","}","  text }}}","w }}}1","w }}}1","# hash","  # hash2","w }}}1","        y();","  text }}}","// comment {{{","# hash","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%4==1?\">1\":v:lnum%4==0?\"<1\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 1,7s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 12,13s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","# hash","    if (x) {","b }}}","b }}}","y {{{2","  # hash2","}","y {{{2","  # hash2","b }}}","// comment {{{","int main() {","}","    if (x) {","# hash","b }}}","}","w }}}1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = '0'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["z }}}2","# hash","    }","x {{{1","int main() {","int main() {","a {{{","plain","\tindented","a {{{","# hash","// comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ","    }","\tindented","# hash","z }}}2","\t\tdeeper","   ","  # hash2","\tindented","b }}}","    if (x) {","  # hash2","// comment {{{","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x {{{1","   ","z }}}2","    if (x) {","   ","b }}}","  text }}}","a {{{","","w }}}1","","","  text }}}","// comment {{{","    if (x) {","\tindented"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","    }","w }}}1","y {{{2","w }}}1","x {{{1","}","a {{{","    if (x) {","","\tindented","int main() {","int main() {","plain","plain","w }}}1","\tindented","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","plain","y {{{2","  text }}}","y {{{2","z }}}2","x {{{1","\t\tdeeper","    if (x) {","int main() {","int main() {","\t\tdeeper","    if (x) {","// comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","        y();","x {{{1","w }}}1","# hash","y {{{2","plain","  # hash2","  text }}}","  text }}}","    if (x) {","        y();","  text }}}","plain","y {{{2","    if (x) {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 4,5s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ","# hash","        y();","\tindented","z }}}2","\tindented","z }}}2","\t\tdeeper","y {{{2","y {{{2","   ","plain","int main() {","  text }}}","        y();"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%4==1?\">1\":v:lnum%4==0?\"<1\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","w }}}1","x {{{1","y {{{2","","\tindented","y {{{2","int main() {","    }","int main() {","  text }}}","\t\tdeeper","  # hash2","// comment {{{","a {{{","}","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t\tdeeper","b }}}","\t\tdeeper","int main() {","","b }}}","int main() {","plain","    }","}","w }}}1","plain"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ","}","plain","}","x {{{1","   ","# hash","\tindented","x {{{1","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"^#\"?\">2\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","\t\tdeeper","}","// comment {{{","  # hash2","\t\tdeeper","z }}}2","y {{{2","    if (x) {","x {{{1","# hash","// comment {{{","a {{{","\t\tdeeper","# hash","","plain"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 12,16s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","int main() {","\t\tdeeper","  text }}}","w }}}1","plain","x {{{1","        y();","plain","    }","    if (x) {","b }}}","plain","# hash","","z }}}2","// comment {{{","z }}}2","}","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'foldlevel(v:lnum-1)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 17G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 5,16s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","w }}}1","w }}}1","    if (x) {","  # hash2","z }}}2","        y();","// comment {{{","a {{{","   ","   ","z }}}2","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 3,6s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","","}","\tindented","","y {{{2","    }","a {{{","z }}}2","int main() {","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","}","    if (x) {","        y();","plain","\tindented","  text }}}","\tindented","# hash","z }}}2","# hash","","    if (x) {","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","w }}}1","    }","\tindented","// comment {{{","    if (x) {","b }}}","\t\tdeeper","        y();","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"^\\\\s*$\"?\"-1\":indent(v:lnum)/&sw'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","","int main() {","y {{{2","x {{{1","int main() {","a {{{","   ","   ","\tindented","    }","x {{{1","plain","}","# hash","","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","\t\tdeeper","   ","w }}}1","   ","b }}}","int main() {","}","x {{{1","y {{{2","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = '\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","a {{{","x {{{1","    }","        y();","","b }}}","   ","\tindented","    if (x) {","","\tindented","    }","a {{{","  text }}}","        y();","  text }}}","# hash","\t\tdeeper",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 18G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","y {{{2","  text }}}","z }}}2","        y();","// comment {{{","a {{{","y {{{2","}","int main() {","# hash","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","  # hash2","w }}}1","a {{{","y {{{2","plain","  # hash2","  text }}}","x {{{1","    }","    }","  # hash2","  text }}}","y {{{2","a {{{","","        y();"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%2?\"a1\":\"s1\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 5,17s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  text }}}","\tindented","# hash","b }}}","w }}}1","z }}}2","  # hash2","\t\tdeeper","\tindented","z }}}2","x {{{1","    }","        y();","    if (x) {","// comment {{{","        y();"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","  # hash2","    if (x) {","y {{{2","  # hash2","        y();","  # hash2","  # hash2","\t\tdeeper","    }","y {{{2","x {{{1","\t\tdeeper","}","# hash","w }}}1","y {{{2","plain"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 17G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","b }}}","    if (x) {","  text }}}","        y();","z }}}2","# hash","  text }}}","w }}}1","  text }}}","// comment {{{","y {{{2","}","z }}}2","x {{{1","b }}}","plain"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","    }","plain","x {{{1","","a {{{","}","int main() {","  text }}}","x {{{1","z }}}2","w }}}1","\t\tdeeper","  # hash2","y {{{2","\t\tdeeper","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%4==1?\">1\":v:lnum%4==0?\"<1\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","\tindented","\t\tdeeper","// comment {{{","}","        y();","   ","z }}}2",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  text }}}","    }","z }}}2","        y();","  # hash2","plain","a {{{","   ","plain","w }}}1","        y();","    }","w }}}1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"[{][{][{]\"?\">1\":getline(v:lnum)=~#\"[}][}][}]\"?\"<1\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","# hash","x {{{1","\tindented","// comment {{{","a {{{","\t\tdeeper","  text }}}","// comment {{{","    if (x) {","   ","a {{{","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 9,10s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    }","  text }}}","        y();","y {{{2","w }}}1","  text }}}","    if (x) {","z }}}2","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t\tdeeper","        y();","a {{{","  # hash2","a {{{","int main() {","","# hash","a {{{","    }","  text }}}","\t\tdeeper","  # hash2","x {{{1","y {{{2","# hash","    }","    }","w }}}1","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ","   ","    if (x) {","}","","# hash","plain","        y();","// comment {{{","}","  # hash2","\t\tdeeper","y {{{2","        y();","}","y {{{2","}","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 1,5s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","   ","\t\tdeeper","int main() {","int main() {","","b }}}","y {{{2","b }}}","int main() {","\tindented","int main() {","a {{{","a {{{","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 9,10s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t\tdeeper","  text }}}","plain","// comment {{{","b }}}","# hash","y {{{2","# hash","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    }","y {{{2","y {{{2","}","x {{{1","x {{{1","x {{{1","z }}}2","   ","int main() {","int main() {","}","}","  # hash2","x {{{1","int main() {","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    }","x {{{1","\tindented","    }","plain","x {{{1","\t\tdeeper","x {{{1","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["z }}}2","}","a {{{","  # hash2","// comment {{{","b }}}","    if (x) {","  # hash2","\t\tdeeper","int main() {","        y();","# hash","    }","plain","x {{{1","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 9,9s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    }","y {{{2","    }","\tindented","y {{{2","  text }}}","\t\tdeeper","a {{{","plain","a {{{","    }","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","        y();","","  text }}}","        y();","x {{{1","","    if (x) {","z }}}2","plain","        y();","w }}}1","x {{{1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%2?\"a1\":\"s1\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","\t\tdeeper","   ","plain","\t\tdeeper","b }}}","","  text }}}","    if (x) {","w }}}1","        y();","int main() {","w }}}1","a {{{","}","b }}}","a {{{","# hash","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%4==1?\">1\":v:lnum%4==0?\"<1\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t\tdeeper","// comment {{{","z }}}2","  text }}}","b }}}","    if (x) {","z }}}2","w }}}1","  text }}}","w }}}1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t\tdeeper","x {{{1","\tindented","}","int main() {","// comment {{{","        y();","   ","    }","}","a {{{","a {{{","  text }}}","int main() {","w }}}1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","\t\tdeeper","  text }}}","z }}}2","y {{{2","   ","  text }}}","  # hash2","  # hash2","z }}}2","// comment {{{","}","w }}}1","  # hash2","  text }}}","z }}}2","y {{{2","int main() {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 18G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","    if (x) {","int main() {","x {{{1","  # hash2","x {{{1","// comment {{{","  text }}}","z }}}2","        y();","   ","plain","x {{{1","x {{{1","\t\tdeeper","w }}}1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t\tdeeper","// comment {{{","y {{{2","\t\tdeeper","# hash","    }","","  text }}}","a {{{","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 3,6s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","x {{{1","  text }}}","y {{{2","   ","","y {{{2","    if (x) {","}","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  text }}}","    }","\tindented","plain","int main() {","   ","    }","plain","// comment {{{","\tindented","  text }}}","","y {{{2","}","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","x {{{1","}","\tindented","   ","  # hash2","   ","w }}}1","w }}}1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","}","z }}}2","int main() {","\t\tdeeper","y {{{2","","\t\tdeeper","   ","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","    if (x) {","}","// comment {{{","\t\tdeeper","// comment {{{","  text }}}","z }}}2","a {{{","\t\tdeeper","  # hash2","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 2,7s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tindented","    if (x) {","  text }}}","w }}}1","}","# hash","# hash","z }}}2","        y();","\t\tdeeper","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","    }","\tindented","x {{{1","x {{{1","# hash","w }}}1","        y();","a {{{","// comment {{{","\t\tdeeper","x {{{1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","}","    if (x) {","x {{{1","z }}}2","w }}}1","    }","}","a {{{","\tindented","# hash","\tindented"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 4,12s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","  text }}}","","\tindented","int main() {","int main() {","\tindented","  # hash2","b }}}","# hash","a {{{","  text }}}","  text }}}","}","  text }}}","b }}}","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","w }}}1","        y();","  # hash2","// comment {{{","// comment {{{","}","  text }}}","x {{{1","\tindented","  # hash2","int main() {","z }}}2","","        y();","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ","// comment {{{","z }}}2","x {{{1","w }}}1","  # hash2","// comment {{{","x {{{1","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"^\\\\s*$\"?\"-1\":indent(v:lnum)/&sw'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","","w }}}1","        y();","        y();","z }}}2","","   ","        y();","// comment {{{","int main() {","int main() {","  # hash2","\tindented","// comment {{{","  # hash2","// comment {{{","w }}}1","}","plain"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","plain","","\tindented","  text }}}","// comment {{{","","plain"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","// comment {{{","z }}}2","x {{{1","  text }}}","a {{{","z }}}2","z }}}2","// comment {{{","y {{{2","y {{{2","w }}}1","int main() {","w }}}1","        y();","int main() {","// comment {{{","\tindented",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 18G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 5,13s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","\tindented","y {{{2","z }}}2","   ","  text }}}","    if (x) {","int main() {","  # hash2","b }}}","\t\tdeeper","# hash","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 5,6s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 4,11s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t\tdeeper","    }","   ","","    }","b }}}","\tindented","int main() {","w }}}1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x {{{1","    }","// comment {{{","x {{{1","\tindented","plain","","y {{{2","","   ","\tindented","plain","        y();","int main() {","    if (x) {","\t\tdeeper","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","  text }}}","int main() {","","x {{{1","","int main() {","\tindented","  text }}}","    }","int main() {","// comment {{{","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","    if (x) {","y {{{2","\t\tdeeper","","    }","","  text }}}","# hash","y {{{2","x {{{1","\tindented"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%4==1?\">1\":v:lnum%4==0?\"<1\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 2,10s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","plain","y {{{2","z }}}2","plain","a {{{","y {{{2","a {{{","y {{{2","}","    if (x) {","plain",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","b }}}","x {{{1","    if (x) {","    }","  text }}}","b }}}","  text }}}","w }}}1","  text }}}","\tindented","b }}}","    }","   ","  # hash2","    if (x) {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","  text }}}","int main() {","\t\tdeeper","}","   ","z }}}2","}","# hash","    }","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","y {{{2","  text }}}","w }}}1","plain","    }","  # hash2","y {{{2","// comment {{{","\tindented","b }}}","  # hash2","}","int main() {","\tindented","\t\tdeeper","    if (x) {","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 2,16s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","plain","   ","x {{{1","}","\tindented","// comment {{{","  text }}}","   ","  # hash2","y {{{2","\tindented","\tindented"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","  # hash2","   ","    if (x) {","    if (x) {","    if (x) {","b }}}","int main() {","w }}}1","b }}}","// comment {{{","\t\tdeeper","// comment {{{","  text }}}","a {{{","    }","x {{{1","# hash","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","    }","  # hash2","  text }}}","y {{{2","a {{{","   ","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    }","  text }}}","  text }}}","        y();","\t\tdeeper","","plain","a {{{","        y();","w }}}1","b }}}","","a {{{","\t\tdeeper","  text }}}","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%4==1?\">1\":v:lnum%4==0?\"<1\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","  # hash2","b }}}","x {{{1","x {{{1","  text }}}","   ","z }}}2",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'foldlevel(v:lnum-1)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","b }}}","    if (x) {","# hash","plain","a {{{","  text }}}","y {{{2","# hash","  text }}}","   ","}","int main() {","x {{{1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","z }}}2","}","plain","plain","z }}}2","}","\t\tdeeper","","int main() {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","    }","}","  # hash2","plain","// comment {{{","// comment {{{","z }}}2",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","a {{{","  # hash2","x {{{1","  # hash2","        y();","// comment {{{","  # hash2","\tindented","x {{{1","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x {{{1","x {{{1","","y {{{2","// comment {{{","z }}}2","    if (x) {","x {{{1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t\tdeeper","    if (x) {","# hash","","  text }}}","y {{{2","\tindented","z }}}2","}","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 3,10s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","   ","\t\tdeeper","","  text }}}","# hash","\t\tdeeper","b }}}","\t\tdeeper","a {{{","y {{{2","# hash","int main() {","plain","\t\tdeeper","# hash","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 7,11s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 1,2s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","w }}}1","  # hash2","  # hash2","plain","x {{{1","   ","  # hash2","plain","plain","# hash","x {{{1","int main() {","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 7,10s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","y {{{2","y {{{2","\t\tdeeper","    }","        y();","    if (x) {","\tindented","\tindented","w }}}1","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"^\\\\s*$\"?\"-1\":indent(v:lnum)/&sw'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 2,8s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["z }}}2","        y();","w }}}1","\t\tdeeper","    if (x) {","  text }}}","x {{{1","\t\tdeeper","z }}}2","a {{{","  # hash2","y {{{2","","  # hash2","int main() {","\tindented","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","a {{{","   ","   ","","b }}}","b }}}","int main() {","// comment {{{","   ","    if (x) {","","// comment {{{","  # hash2","plain"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","y {{{2","x {{{1","int main() {","int main() {","y {{{2","","int main() {","}","  text }}}","    }","   ","y {{{2","x {{{1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 2,6s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","   ","y {{{2","w }}}1","a {{{","  # hash2","  text }}}","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","   ","x {{{1","w }}}1","plain","","plain","    }","\tindented","plain","int main() {","# hash","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"^#\"?\">2\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","    if (x) {","","        y();","y {{{2","w }}}1","a {{{","","    if (x) {","   ","// comment {{{","y {{{2","// comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 10,13s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","int main() {","        y();","  text }}}","    }","y {{{2","y {{{2","        y();","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","    }","}","        y();","plain","\tindented","    if (x) {","  # hash2","   ","x {{{1","\tindented","    }","    if (x) {","  # hash2","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 1,2s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","b }}}","    if (x) {","// comment {{{","plain","\tindented","   ","b }}}","z }}}2","w }}}1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["        y();","z }}}2","plain","\tindented","   ","x {{{1","# hash","    }","    }","        y();",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","    if (x) {","w }}}1","}","z }}}2","   ","plain","z }}}2","\tindented","\tindented","}","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"^#\"?\">2\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","}","z }}}2","\tindented","int main() {","   ","w }}}1","a {{{","    if (x) {","        y();","a {{{","\tindented","","\tindented","z }}}2","","# hash","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 7,18s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","}","  text }}}","    if (x) {","int main() {","","z }}}2","int main() {","z }}}2","w }}}1","z }}}2","  text }}}","w }}}1","plain","}",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","int main() {","","x {{{1","a {{{","  # hash2","b }}}","  # hash2","x {{{1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","y {{{2","y {{{2","b }}}","  # hash2","    }","","a {{{","        y();","   ","\t\tdeeper","b }}}","y {{{2","# hash","","\t\tdeeper","        y();","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","   ","    if (x) {","# hash","x {{{1","\tindented","y {{{2","b }}}","\t\tdeeper","w }}}1","plain","","        y();","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    }","\t\tdeeper","","\t\tdeeper","int main() {","z }}}2","a {{{","# hash","x {{{1","plain","  # hash2","    if (x) {",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'indent(v:lnum)/&sw'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","int main() {","// comment {{{","\tindented","y {{{2","a {{{","    if (x) {","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["z }}}2","  text }}}","\t\tdeeper","\tindented","x {{{1","    }","    }","int main() {","b }}}","  text }}}","        y();","}","y {{{2","x {{{1","    if (x) {","plain","# hash","plain","int main() {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 17G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["        y();","}","  # hash2","\t\tdeeper","// comment {{{","int main() {","  # hash2","   ","\tindented","y {{{2","w }}}1","w }}}1","b }}}","  # hash2","}","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","b }}}","}","z }}}2","\tindented","z }}}2","w }}}1","x {{{1","y {{{2","    if (x) {","  text }}}","int main() {","        y();","        y();"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","y {{{2","plain","\t\tdeeper","int main() {","    }","    }","  text }}}","  # hash2","# hash","b }}}","y {{{2","  # hash2","        y();"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    }","z }}}2","}","w }}}1","# hash","z }}}2","  text }}}","y {{{2","plain","        y();","\t\tdeeper","b }}}","# hash","    if (x) {","plain","  # hash2","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 17G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 3,16s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","        y();","    if (x) {","        y();","a {{{","w }}}1","w }}}1","   ","\t\tdeeper","   ","z }}}2","\t\tdeeper","// comment {{{","}","","z }}}2","   ","\tindented",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 17G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["z }}}2","# hash","w }}}1","  # hash2","    }","}","  text }}}","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","\t\tdeeper","    }","plain","    }","    }","plain","x {{{1","# hash","plain","plain"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","  text }}}","a {{{","","","w }}}1","\tindented","w }}}1","","z }}}2","   ","y {{{2","}","z }}}2","        y();","\tindented","w }}}1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tindented","        y();","# hash","    }","  text }}}","        y();","  text }}}","x {{{1","        y();","// comment {{{","a {{{","int main() {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 6,9s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","a {{{","a {{{","  # hash2","","    }","    if (x) {","}","","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 2,5s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","w }}}1","w }}}1","\t\tdeeper","    if (x) {","","// comment {{{","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 6,7s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","}","// comment {{{","    }","int main() {","  # hash2","\t\tdeeper","z }}}2","    }","w }}}1","# hash","        y();","y {{{2","# hash","\tindented","x {{{1","y {{{2","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","x {{{1","}","# hash","z }}}2","w }}}1","}","b }}}","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 3,6s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","    }","y {{{2","  # hash2","}","b }}}","// comment {{{","\t\tdeeper","y {{{2","\t\tdeeper","# hash","// comment {{{","\t\tdeeper","\tindented","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ","        y();","z }}}2","z }}}2","plain","# hash","z }}}2","    }","","  text }}}","a {{{","w }}}1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tindented","int main() {","// comment {{{","  text }}}","  text }}}","        y();","        y();","w }}}1","    if (x) {","   ","\t\tdeeper","b }}}","        y();","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ","w }}}1","a {{{","","int main() {","a {{{","w }}}1","a {{{","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","plain","z }}}2","        y();","  text }}}","}","\t\tdeeper","\tindented","    if (x) {","\tindented","   ","plain","    if (x) {","   ","  # hash2","int main() {","# hash","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","w }}}1","   ","y {{{2","x {{{1","b }}}","\tindented","   ","   ","        y();","","  text }}}","z }}}2","w }}}1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 5,6s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","int main() {","\tindented","z }}}2","\tindented","plain","// comment {{{","b }}}","        y();","y {{{2","y {{{2","  # hash2","        y();","w }}}1","}","plain","        y();","\t\tdeeper","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","int main() {","int main() {","}","x {{{1","  text }}}","// comment {{{","\t\tdeeper","int main() {","\t\tdeeper","# hash","        y();","","// comment {{{","x {{{1","","# hash","}","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%4==1?\">1\":v:lnum%4==0?\"<1\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["z }}}2","w }}}1","   ","# hash","# hash","}","","int main() {","a {{{","\tindented","    if (x) {","plain","plain"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 6,8s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ","w }}}1","w }}}1","w }}}1","    if (x) {","y {{{2","z }}}2","a {{{","  text }}}","y {{{2","  text }}}","   ","   ","","b }}}","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","","y {{{2","int main() {","  # hash2","}","plain","# hash","a {{{","int main() {","x {{{1","\tindented","}","  # hash2","x {{{1","\t\tdeeper","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","y {{{2","    if (x) {","z }}}2","    if (x) {","   ","  text }}}","z }}}2","y {{{2","x {{{1","  text }}}","\tindented","w }}}1","a {{{","y {{{2","    }","\tindented","z }}}2","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x {{{1","\tindented","    }","b }}}","    if (x) {","","        y();","a {{{","int main() {","  text }}}","   ","a {{{","# hash","plain","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","}","y {{{2","int main() {","// comment {{{","    }","    if (x) {","        y();","  # hash2","int main() {","plain","}","    }","b }}}","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["z }}}2","    }","w }}}1","y {{{2","w }}}1","    if (x) {","  # hash2","","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = '\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 3,5s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","        y();","}","   ","y {{{2","    }","a {{{","# hash","a {{{","    if (x) {","\t\tdeeper","int main() {","y {{{2","// comment {{{","\tindented","b }}}","  # hash2","a {{{","y {{{2","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tindented","// comment {{{","\tindented","    if (x) {","    if (x) {","z }}}2","z }}}2","    }","   ","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","}","   ","        y();","# hash","b }}}","y {{{2","\tindented","   ","  # hash2","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 2,3s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","# hash","    }","x {{{1","y {{{2","","a {{{","plain","a {{{","// comment {{{","    if (x) {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x {{{1","\t\tdeeper","w }}}1","int main() {","plain","    if (x) {","y {{{2","b }}}","int main() {","\tindented","    if (x) {","int main() {","\tindented","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","    if (x) {","        y();","  # hash2","a {{{","a {{{","\t\tdeeper","   ","plain","b }}}","w }}}1","    }","z }}}2","","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x {{{1","a {{{","plain","w }}}1","   ","plain","x {{{1","        y();","a {{{","# hash","}","        y();","\tindented","}","}","        y();","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","\t\tdeeper","// comment {{{","\t\tdeeper","  text }}}","a {{{","  # hash2","   ","\tindented","    if (x) {","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","a {{{","a {{{","z }}}2","b }}}","","    }","        y();","}","\tindented","y {{{2","// comment {{{","y {{{2","plain","}","plain","\tindented","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 8,13s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","}","b }}}","  # hash2","z }}}2","\t\tdeeper","  # hash2","int main() {","   ","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","   ","    }","b }}}","# hash","        y();","    }","w }}}1","int main() {","    if (x) {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"^#\"?\">2\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 2,4s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","        y();","y {{{2","w }}}1","   ","y {{{2","  # hash2","b }}}","// comment {{{","z }}}2","b }}}","w }}}1","    }","    if (x) {","","w }}}1","","    if (x) {","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 18G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 16,17s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","  text }}}","}","plain","","# hash","plain","z }}}2","        y();","b }}}","}","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x {{{1","","\t\tdeeper","   ","y {{{2","# hash","# hash","int main() {","    }","x {{{1","w }}}1","# hash","x {{{1","\tindented","","","y {{{2","int main() {","x {{{1","        y();"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 2,10s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","   ","a {{{","# hash","","a {{{","// comment {{{","int main() {","        y();","    }","","  # hash2","plain","# hash","  text }}}","    if (x) {","int main() {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["z }}}2","\t\tdeeper","z }}}2","  # hash2","# hash","    }","int main() {","\tindented","","b }}}","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    }","y {{{2","int main() {","\tindented","a {{{","a {{{","x {{{1","x {{{1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","","int main() {","","\t\tdeeper","int main() {","w }}}1","z }}}2","\t\tdeeper","w }}}1","x {{{1","    }","","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%5==0'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tindented","// comment {{{","z }}}2","   ","// comment {{{","# hash","# hash","# hash","x {{{1","a {{{","int main() {","    if (x) {","plain","   ","\tindented","w }}}1","a {{{","w }}}1","# hash","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    }","b }}}","a {{{","   ","x {{{1","  # hash2","plain","# hash","x {{{1","// comment {{{","  text }}}","  text }}}","   ","    }","  text }}}","    }","x {{{1","        y();","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'foldlevel(v:lnum-1)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  text }}}","a {{{","\t\tdeeper","\t\tdeeper","\tindented","y {{{2","","x {{{1","x {{{1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%4==1?\">1\":v:lnum%4==0?\"<1\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","}","z }}}2","}","    if (x) {","z }}}2","\tindented","plain","z }}}2","// comment {{{","    }","x {{{1","\tindented","\tindented","b }}}","        y();"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["        y();","    }","z }}}2","plain","   ","}","    if (x) {","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","plain","b }}}","   ","int main() {","","b }}}","# hash","","z }}}2","z }}}2","","w }}}1","y {{{2","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["z }}}2","  # hash2","","a {{{","w }}}1","int main() {","  text }}}","","# hash","","    }","x {{{1","\tindented","int main() {","   ","\t\tdeeper","   ","  text }}}","// comment {{{","    if (x) {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","","plain","plain","x {{{1","   ","x {{{1","}","plain","   ","\t\tdeeper","// comment {{{","a {{{","  text }}}","z }}}2","plain","int main() {","    if (x) {","    }","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"^#\"?\">2\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 11,17s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","\t\tdeeper","plain","w }}}1","        y();","y {{{2","  # hash2","plain","b }}}","w }}}1","a {{{","  # hash2","# hash","a {{{","w }}}1","        y();","\t\tdeeper","\t\tdeeper","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","    }","x {{{1","    }","    }","    if (x) {","\t\tdeeper","        y();","    }",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","\tindented","z }}}2","        y();","}","}","x {{{1","        y();","    if (x) {","int main() {","","    if (x) {","    }","// comment {{{","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 2,7s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","z }}}2","z }}}2","}","    if (x) {","}","z }}}2","","# hash","plain"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","int main() {","plain","    }","  # hash2","int main() {","  text }}}","# hash","    }","\tindented","a {{{","# hash","\tindented","  # hash2","        y();"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"^#\"?\">2\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","\tindented","// comment {{{","x {{{1","        y();","# hash","}","    }","        y();","    if (x) {","  text }}}","    if (x) {","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 1,7s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    }","}","a {{{","// comment {{{","a {{{","\tindented","a {{{","// comment {{{","int main() {","w }}}1","\tindented","b }}}","// comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 3,5s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","# hash","        y();","    if (x) {","  # hash2","    }","a {{{","// comment {{{","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"^\\\\s*$\"?\"-1\":indent(v:lnum)/&sw'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","plain","# hash","x {{{1","}","// comment {{{","\t\tdeeper","plain","  text }}}","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ","a {{{","x {{{1","\t\tdeeper","\t\tdeeper","  # hash2","int main() {","b }}}","    if (x) {","# hash","b }}}","# hash","","w }}}1","   ","    if (x) {","plain","","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","    if (x) {","","y {{{2","    }","  # hash2","x {{{1","  text }}}","\t\tdeeper","x {{{1","    }","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%5==0'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","int main() {","x {{{1","w }}}1","\tindented","\t\tdeeper","w }}}1","z }}}2","\tindented"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ","}","b }}}","  # hash2","  # hash2","int main() {","    }","    }","   ","y {{{2","b }}}","int main() {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","\tindented","# hash","\tindented","w }}}1","x {{{1","}","    if (x) {","w }}}1","w }}}1","y {{{2","","int main() {","// comment {{{","y {{{2","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t\tdeeper","x {{{1","   ","\tindented","// comment {{{","z }}}2","    if (x) {","plain","        y();","    if (x) {","\tindented","        y();","        y();","// comment {{{","\tindented","plain","        y();","        y();","}","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 2,4s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","}","b }}}","   ","\t\tdeeper","  text }}}","plain","\tindented","a {{{","y {{{2","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x {{{1","        y();","w }}}1","\tindented","   ","b }}}","// comment {{{","        y();","// comment {{{","  # hash2","// comment {{{","plain","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","\t\tdeeper","        y();","\t\tdeeper","}","","\t\tdeeper","}","  text }}}","}","int main() {","  text }}}","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    }","z }}}2","b }}}","   ","b }}}","a {{{","b }}}","\tindented","b }}}","// comment {{{","x {{{1","\t\tdeeper","int main() {","x {{{1","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"[{][{][{]\"?\">1\":getline(v:lnum)=~#\"[}][}][}]\"?\"<1\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","plain","# hash","y {{{2","y {{{2","b }}}","}","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x {{{1","\t\tdeeper","}","\t\tdeeper","","b }}}","// comment {{{","\tindented","b }}}","y {{{2","int main() {","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x {{{1","# hash","# hash","    if (x) {","// comment {{{","# hash","    if (x) {","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","int main() {","","\tindented","  # hash2","    }","w }}}1","int main() {","","\tindented","int main() {","  # hash2","a {{{","b }}}","    }","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","","\tindented","    }","  # hash2","w }}}1","\tindented","# hash","","        y();","int main() {","    if (x) {","","w }}}1","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 6,13s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 1,5s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 5,10s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","// comment {{{","    if (x) {","a {{{","","w }}}1","        y();","\t\tdeeper","}","b }}}","    }","plain","a {{{","        y();","  # hash2","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x {{{1","# hash","// comment {{{","    }","z }}}2","    }","int main() {","# hash","   ","z }}}2","  # hash2","b }}}","\tindented"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","z }}}2","\t\tdeeper","b }}}","  # hash2","\t\tdeeper","  # hash2","\tindented","z }}}2","b }}}","}","x {{{1","  # hash2","","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tindented","# hash","  # hash2","","    if (x) {","   ","        y();","        y();","\t\tdeeper","","plain","// comment {{{","  text }}}","    if (x) {","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","        y();","plain","y {{{2","z }}}2","w }}}1","\t\tdeeper","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"^#\"?\">2\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 2,6s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    }","z }}}2","int main() {","x {{{1","        y();","}","   ","    if (x) {","\t\tdeeper","int main() {","y {{{2","b }}}","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    }","  text }}}","int main() {","# hash","\t\tdeeper","","// comment {{{","# hash","    if (x) {","plain","w }}}1","a {{{","x {{{1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 2,8s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","    }","","   ","z }}}2","# hash","  text }}}","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ","","    }","","# hash","    }","  text }}}","    if (x) {","   ","// comment {{{","# hash","z }}}2","w }}}1","\tindented","  text }}}","  text }}}","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 10,16s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","x {{{1","int main() {","a {{{","\tindented","","w }}}1","\t\tdeeper","  text }}}","z }}}2","// comment {{{","","int main() {","a {{{","a {{{","        y();","w }}}1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"^#\"?\">2\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 10,15s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","    if (x) {","# hash","# hash","\tindented","  # hash2","        y();","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 2,8s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","int main() {","a {{{","","}","","x {{{1","","int main() {","z }}}2","y {{{2","        y();","# hash","x {{{1","\t\tdeeper","// comment {{{","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 1,4s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","b }}}","a {{{","   ","\tindented","   ","a {{{","y {{{2","    }","    }","x {{{1","   ","a {{{","    }","a {{{","   ","x {{{1","  # hash2","int main() {","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    }","int main() {","int main() {","   ","w }}}1","   ","z }}}2","a {{{","x {{{1","a {{{","int main() {","w }}}1","    }","w }}}1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","plain","}","    if (x) {","\t\tdeeper","// comment {{{","# hash","","// comment {{{","    }","","  # hash2","   ","// comment {{{","    if (x) {","    if (x) {","\t\tdeeper","\t\tdeeper","int main() {","\tindented"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","plain","\t\tdeeper","\tindented","plain","\tindented","x {{{1","// comment {{{","plain","    if (x) {","        y();","   ","a {{{","z }}}2","y {{{2","        y();"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    }","y {{{2","# hash","b }}}","\t\tdeeper","\tindented","  # hash2","plain","    if (x) {","        y();","        y();"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 5,10s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    }","z }}}2","   ","}","x {{{1","","z }}}2","    if (x) {","x {{{1","int main() {","\tindented","x {{{1","y {{{2","int main() {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","y {{{2","\t\tdeeper","  text }}}","z }}}2","plain","w }}}1","x {{{1","// comment {{{","    }","plain","w }}}1","        y();","    if (x) {","}","        y();","x {{{1","// comment {{{","w }}}1","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 1,10s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","a {{{","b }}}","plain","    if (x) {","        y();","y {{{2","    if (x) {","a {{{","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'foldlevel(v:lnum-1)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tindented","y {{{2","x {{{1","b }}}","z }}}2","        y();","z }}}2","z }}}2","int main() {","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    }","  text }}}","        y();","# hash","","plain","    }","    if (x) {","   ","  text }}}","x {{{1","}","x {{{1","  # hash2","a {{{","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    }","    if (x) {","x {{{1","\t\tdeeper","int main() {","\t\tdeeper","        y();","  text }}}","\t\tdeeper","        y();","plain","  # hash2","  # hash2","\tindented","}","w }}}1","x {{{1","  text }}}","   ","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%2?\"a1\":\"s1\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","    }","  text }}}","}","\t\tdeeper","\t\tdeeper","b }}}","  text }}}","   ","w }}}1","}","a {{{","x {{{1","}","# hash","}","z }}}2","        y();"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["        y();","}","\tindented","y {{{2","w }}}1","plain","int main() {","  text }}}","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%5==0'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","// comment {{{","plain","z }}}2","x {{{1","}","b }}}","y {{{2","  text }}}","    }","a {{{","z }}}2","   ","# hash","a {{{","# hash","\tindented","\t\tdeeper","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 19G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 12,19s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","\tindented","x {{{1","    if (x) {","z }}}2","\t\tdeeper","// comment {{{","# hash","y {{{2","a {{{","    if (x) {","z }}}2","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 6,7s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","x {{{1","   ","","b }}}","y {{{2","int main() {","plain","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"^\\\\s*$\"?\"-1\":indent(v:lnum)/&sw'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","   ","b }}}","  # hash2","y {{{2","\t\tdeeper","\tindented","   ","\tindented","plain","        y();","a {{{","y {{{2","  # hash2","y {{{2","\tindented","# hash","\tindented","        y();"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","  text }}}","b }}}","// comment {{{","","int main() {","z }}}2","w }}}1","    if (x) {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 3,5s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","\t\tdeeper","int main() {","\t\tdeeper","   ","   ","  text }}}","// comment {{{","plain","   ","\tindented"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","int main() {","w }}}1","// comment {{{","y {{{2","int main() {","z }}}2","   ","","  # hash2","// comment {{{","}","    }","  text }}}","# hash","// comment {{{","// comment {{{","b }}}","\t\tdeeper","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","plain","// comment {{{","x {{{1","}","z }}}2","int main() {","        y();","    }","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ","plain","x {{{1","   ","y {{{2","z }}}2","b }}}","}","x {{{1","   ","","   ","\tindented","  # hash2","a {{{","   ","  # hash2","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ","plain","  # hash2","x {{{1","   ","}","        y();","x {{{1","}","    }","y {{{2","  # hash2","z }}}2","w }}}1","","y {{{2","y {{{2","        y();","    }","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"^\\\\s*$\"?\"-1\":indent(v:lnum)/&sw'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","  text }}}","   ","  text }}}","// comment {{{","    if (x) {","\tindented","z }}}2","y {{{2","y {{{2","z }}}2","a {{{","\tindented","  # hash2","y {{{2","a {{{","// comment {{{","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["        y();","# hash","x {{{1","","}","plain","a {{{","b }}}","  # hash2","int main() {","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = '0'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","    }","y {{{2","a {{{","        y();","    if (x) {","x {{{1","    if (x) {","}","        y();","z }}}2","y {{{2","z }}}2","int main() {","b }}}","    }","   ","    if (x) {","        y();"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 5,7s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","\tindented","w }}}1","w }}}1","  # hash2","    }","plain","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","  # hash2","plain","y {{{2","z }}}2","int main() {","plain","        y();","  text }}}","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","\tindented","   ","// comment {{{","  text }}}","a {{{","    }","// comment {{{","\tindented","w }}}1","int main() {","x {{{1","// comment {{{","    }","    if (x) {","int main() {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tindented","# hash","x {{{1","  text }}}","// comment {{{","}","   ","w }}}1","# hash","x {{{1","\tindented","\t\tdeeper","\t\tdeeper","int main() {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 3,8s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ","// comment {{{","plain","// comment {{{","\t\tdeeper","","int main() {",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["z }}}2","x {{{1","}","x {{{1","a {{{","w }}}1","  text }}}","","int main() {","a {{{","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","# hash","        y();","    }","a {{{","y {{{2","b }}}","w }}}1","\t\tdeeper","        y();","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","  text }}}","  text }}}","w }}}1","","\t\tdeeper","}","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ","b }}}","b }}}","z }}}2","a {{{","    if (x) {","\t\tdeeper","a {{{","\t\tdeeper","z }}}2","    }","        y();","    if (x) {","plain","    }","b }}}","        y();"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","   ","  text }}}","   ","plain","w }}}1","int main() {","w }}}1","  # hash2","// comment {{{","  # hash2","        y();","    }","x {{{1","}","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","y {{{2","}","// comment {{{","    if (x) {","\t\tdeeper","}","int main() {","\tindented","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%5==0'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 1,5s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","        y();","int main() {","b }}}","// comment {{{","# hash","    }","\tindented","plain","w }}}1","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%4==1?\">1\":v:lnum%4==0?\"<1\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["        y();","// comment {{{","int main() {","w }}}1","// comment {{{","   ","\tindented","int main() {","    }","","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["z }}}2","   ","plain","        y();","   ","\t\tdeeper","plain","  # hash2","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","\tindented","}","# hash","        y();","b }}}","y {{{2","\t\tdeeper","y {{{2","x {{{1","# hash","\t\tdeeper","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"^\\\\s*$\"?\"-1\":indent(v:lnum)/&sw'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tindented","b }}}","int main() {","a {{{","    if (x) {","w }}}1","// comment {{{","z }}}2","y {{{2","}","  # hash2","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%2?\"a1\":\"s1\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","b }}}","","# hash","","}","a {{{","plain","# hash","b }}}","b }}}","   ","// comment {{{","    }","// comment {{{","plain","  text }}}","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%2?\"a1\":\"s1\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x {{{1","    if (x) {","        y();","   ","int main() {","b }}}","","w }}}1","","  # hash2","plain","\t\tdeeper","b }}}","y {{{2","    }","\t\tdeeper","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["        y();","x {{{1","}","\tindented","plain","plain","a {{{","x {{{1","        y();","}","x {{{1","        y();","  text }}}","x {{{1","b }}}","b }}}","z }}}2","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = '\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","y {{{2","int main() {","z }}}2","}","plain","z }}}2","b }}}","\tindented","x {{{1","plain","// comment {{{","# hash","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","    if (x) {","","w }}}1","z }}}2","","plain","int main() {","z }}}2","z }}}2","    }","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"[{][{][{]\"?\">1\":getline(v:lnum)=~#\"[}][}][}]\"?\"<1\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","a {{{","  text }}}","b }}}","b }}}","z }}}2","w }}}1","    }","  text }}}","  # hash2","z }}}2","\t\tdeeper","// comment {{{","  # hash2","}","# hash","int main() {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","x {{{1","x {{{1","\tindented","b }}}","# hash","plain","\t\tdeeper","  text }}}","  # hash2","  # hash2","        y();","\t\tdeeper","    if (x) {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","","x {{{1","z }}}2","z }}}2","a {{{","b }}}","plain","x {{{1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","w }}}1","   ","}","    if (x) {","b }}}","    }","    if (x) {","y {{{2","  # hash2","    }","b }}}","    if (x) {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t\tdeeper","a {{{","        y();","    }","\t\tdeeper","    }","  # hash2","// comment {{{","","  # hash2","plain","plain","w }}}1","b }}}","  text }}}","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'indent(v:lnum)/&sw'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","a {{{","plain","y {{{2","        y();","}","  # hash2","b }}}","plain","        y();","y {{{2","  text }}}","}","  text }}}","","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","z }}}2","  # hash2","}","    }","    if (x) {","        y();","   ","w }}}1","a {{{","  text }}}","b }}}","w }}}1","        y();"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t\tdeeper","\tindented","x {{{1","   ","  text }}}","  # hash2","\t\tdeeper","    if (x) {","\t\tdeeper","# hash","b }}}","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","    }","    if (x) {","// comment {{{","        y();","        y();","  text }}}","   ","}","\t\tdeeper","   ","plain","w }}}1","# hash","    if (x) {","    if (x) {","   ","plain","\tindented"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","}","b }}}","w }}}1","# hash","plain","y {{{2","   ","        y();","z }}}2","   ","    if (x) {","\tindented","   ","  # hash2","w }}}1","// comment {{{","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 4,16s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","// comment {{{","\t\tdeeper","\tindented","a {{{","   ","\t\tdeeper","b }}}","        y();","\t\tdeeper","int main() {","// comment {{{","z }}}2",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%4==1?\">1\":v:lnum%4==0?\"<1\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 6,14s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","int main() {","a {{{","y {{{2","# hash","        y();","\t\tdeeper","  # hash2","        y();","z }}}2","    }","  # hash2","\tindented","\t\tdeeper","y {{{2","    if (x) {","int main() {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","int main() {","w }}}1","int main() {","plain","y {{{2","int main() {","\t\tdeeper","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","   ","   ","    }","  text }}}","w }}}1","   ","z }}}2","\t\tdeeper","\t\tdeeper","int main() {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 3,11s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","plain","    if (x) {","","b }}}","int main() {","x {{{1","// comment {{{","        y();","}","x {{{1","}","\t\tdeeper","b }}}","b }}}","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ","  text }}}","\t\tdeeper","y {{{2","// comment {{{","    }","    if (x) {","}","}","   ","        y();","// comment {{{",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","   ","\t\tdeeper","","}","// comment {{{","    }","}","y {{{2","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = '0'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tindented","b }}}","\tindented","y {{{2","y {{{2","plain","b }}}","    if (x) {","    }","w }}}1","        y();","    }","x {{{1","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","    if (x) {","  text }}}","}","y {{{2","","\tindented","    if (x) {","w }}}1","\t\tdeeper","    }","  # hash2","","plain","    }","b }}}","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","y {{{2","    if (x) {","\tindented","}","w }}}1","    if (x) {","  text }}}","\tindented","z }}}2","w }}}1","x {{{1","}","// comment {{{","b }}}",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 6,8s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","    if (x) {","w }}}1","    }","\t\tdeeper","b }}}","// comment {{{","w }}}1","// comment {{{","  # hash2","int main() {","\tindented","# hash","}","z }}}2","}","  text }}}","z }}}2","\tindented","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","a {{{","   ","    if (x) {","    }","# hash","}","b }}}","\t\tdeeper","a {{{","b }}}","w }}}1","  # hash2","","\tindented","\t\tdeeper","  # hash2","        y();","        y();"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","   ","z }}}2","\t\tdeeper","","// comment {{{","\t\tdeeper","a {{{","}","b }}}","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'indent(v:lnum)/&sw'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 1,8s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t\tdeeper","plain","    if (x) {","\t\tdeeper","\tindented","# hash","y {{{2","\tindented","int main() {","\tindented","w }}}1","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","// comment {{{","plain","a {{{","  # hash2","z }}}2","# hash","plain","y {{{2","int main() {","a {{{","  text }}}","y {{{2","x {{{1","int main() {","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","y {{{2","plain","// comment {{{","  # hash2","}","# hash","plain","\tindented","y {{{2","x {{{1","a {{{","// comment {{{","a {{{","\tindented","// comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t\tdeeper","\t\tdeeper","    if (x) {","","  text }}}","}","z }}}2","x {{{1","x {{{1","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 4,9s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","\tindented","}","# hash","  text }}}","\t\tdeeper","    if (x) {","a {{{","        y();","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","w }}}1","b }}}","\t\tdeeper","plain","","b }}}","}","    }","z }}}2","// comment {{{","  # hash2","","","   ","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  text }}}","  text }}}","        y();","  text }}}","  text }}}","y {{{2","w }}}1","x {{{1","x {{{1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%2?\"a1\":\"s1\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 5,5s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","plain","        y();","  # hash2","x {{{1","plain","x {{{1","  text }}}","        y();","a {{{","  # hash2","   ","}","b }}}","int main() {","  # hash2","}","}","w }}}1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","w }}}1","b }}}","\t\tdeeper","  # hash2","b }}}","// comment {{{","    if (x) {","x {{{1","    if (x) {","\tindented","b }}}","int main() {","b }}}","    if (x) {","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","\tindented","int main() {","","    }","    }","    }","a {{{","  text }}}","int main() {","  text }}}","# hash","    }","x {{{1","","","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 14,14s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 11,17s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","# hash","\t\tdeeper","","plain","plain","","z }}}2","\tindented","z }}}2","w }}}1","b }}}","z }}}2","    if (x) {","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 8,13s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","x {{{1","b }}}","int main() {","int main() {","# hash","    if (x) {","}","plain","","}","   ","w }}}1","y {{{2","y {{{2","}","        y();"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","# hash","# hash","z }}}2","}","b }}}","b }}}","int main() {","   ","z }}}2","a {{{","a {{{","a {{{","    }","x {{{1","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["        y();","plain","    }","","z }}}2","# hash","b }}}","","    }","}","# hash","        y();","// comment {{{","}","w }}}1","        y();","    if (x) {","  text }}}","int main() {","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","y {{{2","","b }}}","// comment {{{","y {{{2","// comment {{{","        y();","// comment {{{","# hash","        y();","x {{{1","    if (x) {","w }}}1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 4,6s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","x {{{1","y {{{2","    if (x) {","w }}}1","\tindented","  text }}}","x {{{1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","}","  # hash2","\tindented","x {{{1","z }}}2","w }}}1","int main() {","}","    }","x {{{1","  text }}}","        y();","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 8,12s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","# hash","int main() {","  # hash2","   ","int main() {","        y();","        y();","int main() {","    }","  # hash2","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 1,5s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","int main() {","  # hash2","int main() {","    if (x) {","w }}}1","w }}}1","    }","        y();","// comment {{{","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%2?\"a1\":\"s1\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 3,8s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","a {{{","  # hash2","    }","}","# hash","// comment {{{","b }}}","\tindented","a {{{","   ","a {{{","x {{{1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 7,9s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 8,12s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","x {{{1","   ","\t\tdeeper","        y();","   ","w }}}1","    }","// comment {{{","    }","  # hash2","","\tindented","\tindented","    if (x) {","z }}}2","","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 16,17s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","\t\tdeeper","# hash","    if (x) {","}","int main() {","w }}}1","  text }}}","plain","y {{{2","x {{{1","}","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 11,13s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","x {{{1","// comment {{{","plain","x {{{1","  text }}}","\tindented","z }}}2","    }","\tindented","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x {{{1","}","}","// comment {{{","plain","int main() {","}","# hash","plain","// comment {{{","","    }","\tindented","    }","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","int main() {","z }}}2","int main() {","\tindented","        y();","y {{{2","        y();","   ","w }}}1","  text }}}","    }","","int main() {","}","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 9,13s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","// comment {{{","a {{{","    if (x) {","x {{{1","\tindented","   ","\tindented","        y();","","\t\tdeeper","int main() {","// comment {{{","","        y();","","w }}}1","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 1,7s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","\tindented","\t\tdeeper","# hash","  # hash2","// comment {{{","x {{{1","x {{{1","# hash","","x {{{1","    if (x) {","z }}}2","   ","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 3,5s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","a {{{","w }}}1","        y();","\tindented","\t\tdeeper","plain","","\tindented","y {{{2","// comment {{{","x {{{1","    if (x) {","# hash","b }}}","\t\tdeeper","plain","}","\t\tdeeper","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","}","a {{{","b }}}","int main() {","// comment {{{","x {{{1","x {{{1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","  # hash2","w }}}1","y {{{2","    }","   ","int main() {","int main() {","        y();","// comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["z }}}2","x {{{1","}","  # hash2","w }}}1","","        y();","a {{{","","\t\tdeeper","# hash","plain","b }}}","// comment {{{","    if (x) {","# hash","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 4,11s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 2,7s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","","\tindented","   ","// comment {{{","int main() {","y {{{2","# hash","  text }}}","    }","","  text }}}","\tindented","plain","\tindented"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"^#\"?\">2\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 8,14s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 6,15s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","   ","# hash","plain","z }}}2","  text }}}","    if (x) {","// comment {{{","// comment {{{","y {{{2","z }}}2","w }}}1","a {{{","b }}}","int main() {","}","  # hash2","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 6,14s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","    if (x) {","        y();","  # hash2","\tindented","int main() {","int main() {","}","# hash","   ","  text }}}","// comment {{{","y {{{2","}","    }","b }}}","# hash","","        y();","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","z }}}2","\t\tdeeper","y {{{2","# hash","    if (x) {","    }","y {{{2","z }}}2","","w }}}1","  # hash2","z }}}2","int main() {","b }}}","plain"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tindented","y {{{2","a {{{","w }}}1","x {{{1","    }","    if (x) {","x {{{1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 2,5s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["z }}}2","a {{{","\t\tdeeper","z }}}2","}","int main() {","// comment {{{","a {{{","a {{{","a {{{","// comment {{{","z }}}2","z }}}2","\tindented","plain"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = '\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tindented","a {{{","\t\tdeeper","        y();","y {{{2","  text }}}","\t\tdeeper","        y();","   ","  # hash2","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'foldlevel(v:lnum-1)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 9,10s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","\tindented","        y();","plain","  # hash2","plain","y {{{2","x {{{1","plain","  # hash2","z }}}2","x {{{1","x {{{1","\tindented","y {{{2","   ","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 3,8s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 1,8s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","  text }}}","b }}}","y {{{2","    if (x) {","\t\tdeeper","// comment {{{","plain","  text }}}","a {{{","\tindented","w }}}1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","        y();","x {{{1","w }}}1","z }}}2","plain","","  text }}}","y {{{2","    }","z }}}2","  text }}}","a {{{","b }}}","w }}}1","w }}}1","","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","# hash","}","  # hash2","y {{{2","  text }}}","}","   ","int main() {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 5,9s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tindented","   ","plain","w }}}1","a {{{","  text }}}","}","    if (x) {","x {{{1","plain","   ","    if (x) {","# hash","b }}}","int main() {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 2,11s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","b }}}","int main() {","","","   ","","# hash","        y();","        y();","","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"^\\\\s*$\"?\"-1\":indent(v:lnum)/&sw'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","","z }}}2","x {{{1","}","y {{{2","y {{{2","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t\tdeeper","","int main() {","    if (x) {","  text }}}","        y();","        y();","w }}}1","  text }}}","plain","    if (x) {","# hash","int main() {","        y();","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    }","w }}}1","w }}}1","  text }}}","# hash","\t\tdeeper","x {{{1","// comment {{{","a {{{","plain","  # hash2","}","","w }}}1","    if (x) {","\t\tdeeper","b }}}","plain","","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 7,10s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","}","\tindented","\t\tdeeper","  # hash2","plain","y {{{2","// comment {{{","   ","","    if (x) {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","z }}}2","    }","\t\tdeeper","  # hash2","}","    if (x) {","// comment {{{","    if (x) {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x {{{1","\t\tdeeper","y {{{2","\tindented","z }}}2","w }}}1","y {{{2","\t\tdeeper","  # hash2","plain","y {{{2","  # hash2","    if (x) {","    }","\tindented","    }","\tindented","        y();"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%5==0'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t\tdeeper","","   ","    if (x) {","z }}}2","x {{{1","        y();","z }}}2","    if (x) {","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%4==1?\">1\":v:lnum%4==0?\"<1\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","a {{{","a {{{","    if (x) {","    if (x) {","# hash","    if (x) {","  text }}}","a {{{","a {{{","  text }}}","    if (x) {","w }}}1","// comment {{{","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","# hash","# hash","  # hash2","        y();","# hash","}","int main() {","","}","   ","a {{{","\t\tdeeper","# hash","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["        y();","z }}}2","plain","  text }}}","        y();","        y();","","# hash","b }}}","   ","\t\tdeeper","   ","w }}}1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = '\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","    if (x) {","\tindented","}","\t\tdeeper","// comment {{{","  # hash2","    }","// comment {{{","        y();","b }}}","a {{{","\tindented","b }}}","  # hash2","a {{{","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","// comment {{{","\tindented","    if (x) {","w }}}1","\t\tdeeper","    if (x) {","","","  text }}}","y {{{2","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","}","x {{{1","z }}}2","z }}}2","}","        y();","   ","\t\tdeeper","int main() {","int main() {","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 8,8s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","b }}}","    if (x) {","   ","b }}}","y {{{2","// comment {{{","a {{{","","        y();","}","w }}}1","# hash","plain"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 7,10s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","w }}}1","plain","# hash","    }","}","int main() {","x {{{1","z }}}2","plain","x {{{1","y {{{2","x {{{1","\tindented","","    if (x) {","   ","a {{{","","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 13,13s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","z }}}2","}","","b }}}","// comment {{{","// comment {{{","b }}}","\t\tdeeper","w }}}1","\tindented","// comment {{{","    }","  # hash2","w }}}1","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    }","        y();","   ","\tindented","    if (x) {","   ","","y {{{2","\tindented","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 8,10s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","  # hash2","    if (x) {","","a {{{","        y();","b }}}","int main() {","// comment {{{","}","}","b }}}","y {{{2","\tindented","w }}}1","x {{{1","int main() {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 8,10s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","}","  # hash2","\tindented","    }","w }}}1","   ","    if (x) {","\t\tdeeper","y {{{2","int main() {","   ","x {{{1","y {{{2","x {{{1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","        y();","    }","  # hash2","","}","y {{{2","\t\tdeeper","y {{{2","    if (x) {","z }}}2","// comment {{{","# hash","    }","  # hash2","        y();","plain"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"[{][{][{]\"?\">1\":getline(v:lnum)=~#\"[}][}][}]\"?\"<1\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 16,16s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","\tindented","z }}}2","","y {{{2","}","b }}}","w }}}1","        y();","   ","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%2?\"a1\":\"s1\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  text }}}","  # hash2","z }}}2","   ","b }}}","  # hash2","   ","}","y {{{2","        y();","  # hash2","a {{{","\tindented","a {{{","x {{{1","int main() {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 7,11s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","        y();","b }}}","plain","z }}}2","","a {{{","","w }}}1","   ","    }","    }","a {{{","   ","x {{{1","        y();","b }}}","int main() {","w }}}1","// comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","  text }}}","w }}}1","a {{{","        y();","# hash","  text }}}","// comment {{{","# hash","}","","}","  text }}}","        y();","int main() {","","  # hash2","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%2?\"a1\":\"s1\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","    }","b }}}","   ","plain","    if (x) {","   ","// comment {{{","    }","    if (x) {","y {{{2","        y();","\tindented","z }}}2","\t\tdeeper","        y();","   ","   ","// comment {{{","x {{{1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","z }}}2","        y();","plain","// comment {{{","plain","a {{{","   ","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 3,7s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","        y();","\t\tdeeper","y {{{2","a {{{","int main() {","plain","# hash","x {{{1","    if (x) {","x {{{1","plain","plain","w }}}1","y {{{2","b }}}","b }}}","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","plain","int main() {","w }}}1","w }}}1","}","   ","\tindented","a {{{","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'indent(v:lnum)/&sw'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","   ","        y();","  text }}}","z }}}2","plain","  text }}}","a {{{","z }}}2","a {{{","x {{{1","    }","    }","  # hash2","b }}}","    }","   ","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    }","\t\tdeeper","        y();","}","\tindented","z }}}2","    }","plain","# hash","    }","\t\tdeeper","w }}}1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["z }}}2","}","\t\tdeeper","x {{{1","// comment {{{","}","    if (x) {","int main() {","        y();","    }","w }}}1","int main() {","z }}}2","b }}}","z }}}2","# hash","a {{{","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 1,18s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["z }}}2","    }","z }}}2","   ","\t\tdeeper","z }}}2","# hash","    if (x) {","b }}}","# hash","","","w }}}1","w }}}1","b }}}","z }}}2","int main() {","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 3,9s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","a {{{","// comment {{{","w }}}1","a {{{","b }}}","x {{{1","# hash","// comment {{{","  text }}}","// comment {{{","b }}}","w }}}1","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","  text }}}","int main() {","z }}}2","y {{{2","\t\tdeeper","    if (x) {","z }}}2","   ","        y();","  # hash2","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","","x {{{1","  text }}}","        y();","plain","a {{{","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'foldlevel(v:lnum-1)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 4,8s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t\tdeeper","int main() {","\t\tdeeper","x {{{1","        y();","int main() {","# hash","z }}}2","","w }}}1","  text }}}","w }}}1","","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 1,13s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 14,14s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","x {{{1","# hash","    }","a {{{","    }","b }}}","y {{{2","        y();","# hash","","b }}}","    }","    }","}","x {{{1","\tindented","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 17G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tindented","plain","  # hash2","int main() {","plain","b }}}","b }}}","# hash","plain","w }}}1","plain","x {{{1","// comment {{{","        y();","a {{{","x {{{1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ","z }}}2","        y();","    if (x) {","\t\tdeeper","plain","b }}}","int main() {","    }","\tindented","x {{{1","    if (x) {","\t\tdeeper","","plain","        y();","x {{{1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 3,17s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","// comment {{{","// comment {{{","b }}}","# hash","    if (x) {","y {{{2","        y();","z }}}2","x {{{1","y {{{2","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","    }","","   ","  # hash2","b }}}","}","z }}}2","    if (x) {","# hash","z }}}2","w }}}1","x {{{1","# hash","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"^#\"?\">2\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","plain","// comment {{{","a {{{","    if (x) {","// comment {{{","    if (x) {","a {{{","   ","y {{{2","    if (x) {","x {{{1","x {{{1","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 7,12s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","a {{{","plain","}","z }}}2","plain","z }}}2","\t\tdeeper","    if (x) {","int main() {","y {{{2","z }}}2","a {{{","   ","\t\tdeeper","int main() {","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = '0'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 17G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["z }}}2","b }}}","  # hash2","y {{{2","x {{{1","\tindented","  text }}}","a {{{","w }}}1","// comment {{{","   ","  # hash2","b }}}","a {{{","}","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","\tindented","\tindented","int main() {","  text }}}","int main() {","\t\tdeeper","// comment {{{","    }","    }","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","plain","z }}}2","   ","plain","    if (x) {","x {{{1","// comment {{{","plain","  text }}}","  # hash2","}","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","","z }}}2","# hash","  # hash2","x {{{1","# hash","a {{{","  text }}}","plain","   ","b }}}","  text }}}","a {{{","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","a {{{","   ","// comment {{{","x {{{1","  # hash2","\tindented","# hash","        y();","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 4,9s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","w }}}1","w }}}1","y {{{2","b }}}","    if (x) {","// comment {{{","   ","}","\t\tdeeper","x {{{1","}","// comment {{{","\t\tdeeper","\tindented","\tindented"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","  text }}}","int main() {","        y();","plain","plain","   ","    }","x {{{1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","int main() {","plain","\tindented","  # hash2","int main() {","x {{{1","b }}}","}","        y();","w }}}1","// comment {{{","plain","","","z }}}2","        y();","y {{{2",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 13,14s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","// comment {{{","# hash","# hash","w }}}1","x {{{1","}","x {{{1","\tindented","        y();","x {{{1","b }}}","\tindented"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 4,12s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 4,7s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","b }}}","z }}}2","int main() {","z }}}2","# hash","","    if (x) {","    }","a {{{","x {{{1","}","// comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"^\\\\s*$\"?\"-1\":indent(v:lnum)/&sw'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","y {{{2","// comment {{{","x {{{1","}","    if (x) {","b }}}","# hash","        y();","int main() {","// comment {{{","        y();"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["z }}}2","        y();","   ","    }","b }}}","\tindented","z }}}2","  text }}}","w }}}1","z }}}2","}","","# hash","}","int main() {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 5,9s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  text }}}","\tindented","w }}}1","    if (x) {","x {{{1","w }}}1","\t\tdeeper","x {{{1","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"^#\"?\">2\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","}","b }}}","        y();","    if (x) {","\t\tdeeper","    if (x) {","plain","z }}}2","plain","x {{{1","        y();","}","a {{{","# hash","  # hash2","a {{{","  text }}}","        y();","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"^\\\\s*$\"?\"-1\":indent(v:lnum)/&sw'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 5,13s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","        y();","int main() {","  text }}}","y {{{2","}","","  # hash2","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","# hash","   ","b }}}","b }}}","   ","w }}}1","}","x {{{1","x {{{1","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","\t\tdeeper","    }","b }}}","\t\tdeeper","  # hash2","\t\tdeeper","    }","y {{{2","// comment {{{","","z }}}2","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 5,6s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","    }","int main() {","w }}}1","    if (x) {","","","}","a {{{","b }}}","int main() {","y {{{2","    }","a {{{","    }","w }}}1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 2,3s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","z }}}2","","    }","y {{{2","b }}}","    }","// comment {{{","    }","\tindented","        y();","        y();","x {{{1","# hash","z }}}2","  text }}}","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","z }}}2","int main() {","z }}}2","    }","a {{{","  text }}}","   ","    if (x) {","w }}}1","    if (x) {","int main() {","\t\tdeeper","a {{{","\t\tdeeper","  text }}}","plain"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    }","\tindented","        y();","    if (x) {","b }}}","w }}}1","\t\tdeeper","","    if (x) {","    if (x) {","   ","y {{{2","int main() {","a {{{","        y();","\tindented","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["        y();","b }}}","  # hash2","a {{{","","  text }}}","int main() {","a {{{","b }}}","  text }}}","  text }}}","int main() {","int main() {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["z }}}2","  text }}}","\t\tdeeper","        y();","  # hash2","        y();","}","    if (x) {","","  text }}}","b }}}","y {{{2","int main() {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ","  # hash2","x {{{1","\tindented","// comment {{{","  # hash2","b }}}","   ","        y();","    }","   ","","  text }}}","    if (x) {","plain","int main() {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 1,4s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  text }}}","  # hash2","   ","    }","  text }}}","int main() {","w }}}1","# hash","        y();","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 1,2s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","}","  text }}}","","# hash","   ","  # hash2","\t\tdeeper","w }}}1","y {{{2","    if (x) {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t\tdeeper","        y();","  text }}}","plain","b }}}","   ","int main() {","// comment {{{","        y();","b }}}","a {{{","    }","plain","w }}}1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 4,11s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tindented","a {{{","","   ","","    }","  # hash2","","        y();","}","  text }}}","    }","z }}}2","z }}}2","x {{{1","        y();"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'indent(v:lnum)/&sw'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","# hash","z }}}2","}","        y();","b }}}","w }}}1","x {{{1","b }}}","z }}}2","  text }}}","a {{{","int main() {","plain","// comment {{{","   ","        y();","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%2?\"a1\":\"s1\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","int main() {","","plain","}","# hash","    }","# hash","b }}}","# hash","y {{{2","\t\tdeeper","x {{{1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%5==0'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 4,10s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","  text }}}","b }}}","\tindented","x {{{1","        y();","# hash","plain","    if (x) {","   ","y {{{2","\t\tdeeper","        y();","# hash","int main() {","int main() {","plain","b }}}","int main() {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x {{{1","x {{{1","y {{{2","    if (x) {","b }}}","","}","\tindented","z }}}2","   ","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","y {{{2","  # hash2","    if (x) {","   ","}","","        y();","z }}}2","x {{{1","    }","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  text }}}","b }}}","x {{{1","    if (x) {","w }}}1","\tindented","\tindented","}","","","","}","x {{{1","w }}}1","","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","","  # hash2","int main() {","  text }}}","# hash","  text }}}","y {{{2","x {{{1","z }}}2","int main() {","# hash","    }","// comment {{{","w }}}1","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","z }}}2","\tindented","y {{{2","    }","y {{{2","// comment {{{","\tindented","x {{{1","z }}}2","    if (x) {","w }}}1","    if (x) {","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 2,7s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tindented","// comment {{{","// comment {{{","b }}}","a {{{","\t\tdeeper","  text }}}","z }}}2","a {{{","        y();","# hash","}","}","\tindented","# hash","z }}}2","","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"^#\"?\">2\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 13,16s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","w }}}1","\tindented","y {{{2","    if (x) {","}","  text }}}","int main() {","\tindented","int main() {","w }}}1","a {{{","int main() {","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%5==0'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","  text }}}","z }}}2","b }}}","\tindented","z }}}2","a {{{","# hash","  text }}}","    if (x) {","    if (x) {","w }}}1","   ","w }}}1","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 7,15s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","\t\tdeeper","   ","   ","plain","b }}}","        y();","    }","z }}}2","w }}}1","plain","}","    if (x) {","\tindented","w }}}1","  # hash2","    }","  text }}}","w }}}1","int main() {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t\tdeeper","// comment {{{","        y();","  text }}}","a {{{","    if (x) {","\t\tdeeper","\tindented","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 1,5s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  text }}}","    if (x) {","    }","        y();","a {{{","\t\tdeeper","x {{{1","# hash","# hash","b }}}","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","  text }}}","w }}}1","b }}}","int main() {","}","// comment {{{","int main() {","        y();","    if (x) {","b }}}","  text }}}","y {{{2","\t\tdeeper","z }}}2","z }}}2","\t\tdeeper","}","# hash","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 17G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 7,12s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","\t\tdeeper","  text }}}","\tindented","// comment {{{","z }}}2","  # hash2","   ","\t\tdeeper","    }","// comment {{{","    if (x) {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","x {{{1","b }}}","    }","# hash","\tindented","x {{{1","# hash","// comment {{{","# hash","y {{{2","\t\tdeeper","}","","    if (x) {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","    if (x) {","b }}}","# hash","# hash","","# hash","w }}}1","// comment {{{","}","// comment {{{","  # hash2","\t\tdeeper","b }}}","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","\tindented","# hash","a {{{","","\tindented","\tindented","\tindented","w }}}1","z }}}2","int main() {","\tindented","  text }}}","","    }","  # hash2","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"^#\"?\">2\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ","    if (x) {","int main() {","    if (x) {","  # hash2","a {{{","","   ","  # hash2","z }}}2","x {{{1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","w }}}1","// comment {{{","x {{{1","\tindented","w }}}1","z }}}2","   ","    }","   ","y {{{2","  # hash2","int main() {","int main() {","","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","}","   ","# hash","}","int main() {","}","  text }}}","w }}}1","\tindented","a {{{","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 5,6s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 4,9s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 1,1s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","// comment {{{","int main() {","z }}}2","        y();","x {{{1","  # hash2","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'foldlevel(v:lnum-1)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","    if (x) {","y {{{2","b }}}","        y();","  text }}}","x {{{1","    if (x) {","# hash","}","","y {{{2","w }}}1","a {{{","        y();","plain","y {{{2","a {{{","a {{{","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 16,20s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 19G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","y {{{2","x {{{1","plain","}","y {{{2","a {{{","  # hash2","    if (x) {","}","    }","int main() {","y {{{2","x {{{1","x {{{1","  text }}}","}","  text }}}","b }}}","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 10,16s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 5,17s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 11,17s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","// comment {{{","  text }}}","a {{{","int main() {","plain","    }","# hash","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","# hash","\tindented","z }}}2","plain","  text }}}","x {{{1","\t\tdeeper","\tindented","y {{{2","\t\tdeeper","b }}}","","        y();","}","    if (x) {","int main() {","int main() {","\tindented","\tindented"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%2?\"a1\":\"s1\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 20G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","int main() {","// comment {{{","\t\tdeeper","    if (x) {","int main() {","    }","    }","","w }}}1","  text }}}","plain","y {{{2","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = '\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","  text }}}","}","    if (x) {","\tindented","b }}}","\t\tdeeper","# hash","b }}}","\tindented","# hash","  text }}}","\tindented"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 6,10s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  text }}}","# hash","}","w }}}1","  # hash2","    }","x {{{1","\tindented","        y();","a {{{","b }}}","    }","","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","   ","a {{{","a {{{","z }}}2","w }}}1","}","x {{{1","  # hash2","a {{{","    }","x {{{1",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","   ","  # hash2","// comment {{{","}","w }}}1","int main() {","# hash","    if (x) {","// comment {{{","}","# hash","z }}}2","    }","   ","z }}}2","        y();","w }}}1","// comment {{{","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'indent(v:lnum)/&sw'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tindented","// comment {{{","\tindented","}","int main() {","x {{{1","int main() {","        y();","z }}}2","   ","   ","int main() {","z }}}2","a {{{","w }}}1","x {{{1","// comment {{{","        y();","int main() {","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'indent(v:lnum)/&sw'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","}","// comment {{{","plain","x {{{1","    }","# hash","plain","plain","# hash","","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 5,6s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 10,12s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["z }}}2","a {{{","# hash","a {{{","        y();","int main() {","plain","    if (x) {","\t\tdeeper","z }}}2","\tindented","w }}}1","a {{{","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 2,6s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","plain","# hash","        y();","    }","\t\tdeeper","# hash","int main() {","# hash","\tindented"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 1,2s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","}","   ","    if (x) {","y {{{2","b }}}","}","z }}}2","  # hash2","    }","# hash","        y();","        y();","  text }}}","\tindented"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%2?\"a1\":\"s1\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 3,5s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["z }}}2","  text }}}","# hash","w }}}1","    if (x) {","w }}}1","   ","plain","   ","x {{{1","","  text }}}","        y();","z }}}2","  # hash2","","}","x {{{1","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%4==1?\">1\":v:lnum%4==0?\"<1\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 17G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","    if (x) {","        y();","  text }}}","y {{{2","# hash","\t\tdeeper","        y();","plain","        y();","int main() {","  # hash2","int main() {","y {{{2","x {{{1","w }}}1","y {{{2","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 10,18s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","    if (x) {","    if (x) {","\t\tdeeper","x {{{1","a {{{","    }","a {{{","    if (x) {","y {{{2","# hash","   ","   ","# hash","z }}}2","  text }}}","plain","plain"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 9,11s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","x {{{1","x {{{1","  text }}}","y {{{2","\t\tdeeper","x {{{1","   ","int main() {","int main() {","   ","    if (x) {","  text }}}","// comment {{{","int main() {","\tindented","        y();","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 3,16s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","  text }}}","# hash","w }}}1","b }}}","x {{{1","w }}}1","b }}}","a {{{","int main() {","int main() {","\tindented","\t\tdeeper","\t\tdeeper","\tindented","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","    }","z }}}2","   ","// comment {{{","// comment {{{","    }","// comment {{{","\tindented","z }}}2","  # hash2","  # hash2","# hash","  text }}}","z }}}2","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","w }}}1","int main() {","}","  # hash2","   ","int main() {","  # hash2","int main() {","// comment {{{","","        y();","// comment {{{","        y();","  text }}}","int main() {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 3,12s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","   ","# hash","a {{{","x {{{1","y {{{2","a {{{","        y();","","int main() {","    }","}","","\tindented","b }}}","x {{{1","        y();","y {{{2","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","","z }}}2","// comment {{{","x {{{1","    if (x) {","\tindented","  text }}}","b }}}","    if (x) {","    if (x) {","x {{{1","  text }}}","  # hash2","\tindented","z }}}2","","  text }}}","y {{{2","plain"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","# hash","","# hash","\t\tdeeper","x {{{1","}","    }","w }}}1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 2,8s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  text }}}","y {{{2","\t\tdeeper","    if (x) {","b }}}","\tindented","  # hash2","}","\tindented","   ","w }}}1","    if (x) {","plain","b }}}","b }}}","","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 17G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","\tindented","a {{{","   ","// comment {{{","  text }}}","  # hash2","  # hash2","# hash","x {{{1","w }}}1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","a {{{","  text }}}","  # hash2","x {{{1","   ","}","        y();","   ","w }}}1","plain","x {{{1","\t\tdeeper","    }","\tindented","\t\tdeeper","plain","   ","w }}}1","plain"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","        y();","   ","        y();","b }}}","        y();","x {{{1","// comment {{{","w }}}1","w }}}1","\t\tdeeper","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"^#\"?\">2\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    }","x {{{1","    if (x) {","        y();","int main() {","","// comment {{{","b }}}","  # hash2","","z }}}2","}","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x {{{1","x {{{1","\t\tdeeper","  text }}}","        y();","}","z }}}2","# hash","int main() {","\t\tdeeper","w }}}1","b }}}","\tindented","int main() {","z }}}2","x {{{1","y {{{2","   ","b }}}",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = '0'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 17G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t\tdeeper","  # hash2","  text }}}","  text }}}","b }}}","  text }}}","a {{{","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 4,7s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","z }}}2","","  text }}}","int main() {","    if (x) {","   ","# hash","// comment {{{","x {{{1","z }}}2","","\t\tdeeper","        y();","  text }}}","x {{{1","a {{{","}","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 3,13s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","  # hash2","// comment {{{","  # hash2","\t\tdeeper","b }}}","\tindented","b }}}","plain","x {{{1","int main() {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 10,11s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tindented","x {{{1","# hash","  text }}}","plain","a {{{","\tindented","// comment {{{","# hash","plain","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 5,6s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 5,7s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x {{{1","    if (x) {","\t\tdeeper","# hash","int main() {","}","    if (x) {","        y();","    }","z }}}2","   ","b }}}","\t\tdeeper","  text }}}","  text }}}","z }}}2","y {{{2","}","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 6,16s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 4,18s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","","    }","# hash","# hash","\t\tdeeper","\t\tdeeper","  text }}}","  # hash2","        y();","// comment {{{","# hash","  text }}}","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 4,4s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","        y();","        y();","        y();","plain","  # hash2","plain","z }}}2","    }","// comment {{{","","        y();","// comment {{{","# hash","\t\tdeeper","        y();","y {{{2","    }","w }}}1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"^\\\\s*$\"?\"-1\":indent(v:lnum)/&sw'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 3,6s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t\tdeeper","x {{{1","        y();","        y();","w }}}1","y {{{2","z }}}2","plain","// comment {{{","  text }}}","  text }}}","    }","a {{{","// comment {{{","}","  # hash2","}","        y();","    if (x) {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 17G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 3,6s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ","z }}}2","","  # hash2","    if (x) {","w }}}1","y {{{2","// comment {{{","x {{{1","        y();","\tindented"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 5,6s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    }","w }}}1","a {{{","# hash","","plain","    if (x) {","b }}}","  # hash2","y {{{2","# hash","b }}}","a {{{","int main() {","  text }}}","        y();","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","// comment {{{","# hash","  # hash2","\t\tdeeper","plain","    }","   ","w }}}1","plain",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 4,11s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","  # hash2","// comment {{{","y {{{2","  text }}}","  # hash2","   ","z }}}2","int main() {","x {{{1","b }}}","\t\tdeeper","\tindented","b }}}","        y();","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","  text }}}","int main() {","x {{{1","    if (x) {","w }}}1","    }","x {{{1","    if (x) {","\t\tdeeper","\t\tdeeper","a {{{","b }}}","int main() {","b }}}","# hash","}","z }}}2","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%5==0'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","","  # hash2","}","   ","  text }}}","y {{{2","\tindented","// comment {{{","plain","x {{{1","","\tindented","# hash","w }}}1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 4,8s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","# hash","x {{{1","   ","# hash","x {{{1","}","x {{{1","z }}}2","# hash","plain","w }}}1","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","        y();","x {{{1","\tindented","// comment {{{","a {{{","\tindented","\tindented","y {{{2","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"[{][{][{]\"?\">1\":getline(v:lnum)=~#\"[}][}][}]\"?\"<1\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","y {{{2","x {{{1","   ","    if (x) {","b }}}","// comment {{{","\t\tdeeper","x {{{1","    }","  # hash2",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 2,11s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 2,12s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  text }}}","// comment {{{","  text }}}","   ","plain","b }}}","        y();","x {{{1","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","  text }}}","y {{{2","w }}}1","int main() {","\t\tdeeper","\tindented","int main() {","    }","","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 7,9s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","\t\tdeeper","\tindented","\tindented","w }}}1","# hash","\t\tdeeper","        y();","\t\tdeeper","y {{{2","int main() {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"^#\"?\">2\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","plain","a {{{","a {{{","w }}}1","a {{{","y {{{2","// comment {{{","# hash","}","  # hash2","int main() {","# hash","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","    }","\t\tdeeper","\t\tdeeper","    if (x) {","y {{{2","  text }}}","b }}}","z }}}2","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"^#\"?\">2\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","\t\tdeeper","","}","a {{{","b }}}","b }}}","a {{{","plain","int main() {","w }}}1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","\t\tdeeper","b }}}","        y();","x {{{1","","w }}}1","    }","","        y();"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t\tdeeper","// comment {{{","   ","b }}}","        y();","   ","  text }}}","y {{{2","// comment {{{","b }}}","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"^\\\\s*$\"?\"-1\":indent(v:lnum)/&sw'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["z }}}2","    }","    if (x) {","","a {{{","a {{{","y {{{2","    }","y {{{2","int main() {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","\tindented","// comment {{{","z }}}2","int main() {","\tindented","  # hash2","","  text }}}","x {{{1","// comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","  text }}}","# hash","plain","        y();","int main() {","z }}}2","\tindented","z }}}2","a {{{","}","    if (x) {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t\tdeeper","}","    }","z }}}2","}","int main() {","  # hash2","b }}}","\tindented","// comment {{{","# hash","","    if (x) {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%4==1?\">1\":v:lnum%4==0?\"<1\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","w }}}1","w }}}1","y {{{2","   ","plain","z }}}2","    }","x {{{1","// comment {{{","w }}}1","a {{{","x {{{1","  text }}}","  text }}}","a {{{","   ","int main() {","z }}}2","// comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 17G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 6,7s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","w }}}1","  # hash2","int main() {","plain","b }}}","\t\tdeeper","\t\tdeeper","  # hash2","}","  # hash2","  # hash2","\tindented"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t\tdeeper","b }}}","}","a {{{","}","x {{{1","\t\tdeeper","x {{{1","int main() {","","  # hash2","y {{{2","a {{{","b }}}","  # hash2","  text }}}","\tindented","plain","\tindented"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tindented","\tindented","w }}}1","   ","z }}}2","\tindented","        y();","\tindented"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","a {{{","  # hash2","    }","plain","    if (x) {","y {{{2","// comment {{{","   ","   ","int main() {","# hash","w }}}1","\tindented","a {{{","        y();","// comment {{{","plain"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","}","\t\tdeeper","   ","  # hash2","a {{{","        y();","plain","  text }}}","a {{{","}","\t\tdeeper","    }","z }}}2","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tindented","\tindented","z }}}2","int main() {","int main() {","x {{{1","# hash","x {{{1","b }}}","b }}}","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'indent(v:lnum)/&sw'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","","b }}}","b }}}","}","","\t\tdeeper","# hash","    }","  # hash2","# hash","        y();","    }","   ","    if (x) {","    }","   ","   ","y {{{2","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","","\t\tdeeper","z }}}2","# hash","b }}}","b }}}","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["z }}}2","   ","    }","        y();","x {{{1","  text }}}","z }}}2","x {{{1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 3,3s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","w }}}1","        y();","z }}}2","  # hash2","plain","   ","w }}}1","y {{{2","","z }}}2","   ","z }}}2","}","w }}}1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","        y();","// comment {{{","# hash","  # hash2","\t\tdeeper","    if (x) {","y {{{2","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 4,5s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["        y();","","w }}}1","  text }}}","}","}","","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = '\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","# hash","w }}}1","// comment {{{","// comment {{{","a {{{","}","\tindented","// comment {{{","\t\tdeeper","a {{{","        y();","\t\tdeeper","\tindented","w }}}1","\t\tdeeper","x {{{1","\t\tdeeper","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 5,7s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","\tindented","   ","  text }}}","  text }}}","    if (x) {","    }","\tindented","plain","int main() {","  # hash2","w }}}1","  text }}}","w }}}1","// comment {{{","w }}}1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","y {{{2","  # hash2","  # hash2","    if (x) {","    }","  # hash2","    }","y {{{2","// comment {{{","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","b }}}","","// comment {{{","a {{{","        y();","    }","x {{{1","  # hash2","int main() {","b }}}","    }","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["        y();","// comment {{{","   ","a {{{","plain","        y();","    }","plain","int main() {","}","plain","  # hash2","# hash","  text }}}","    if (x) {","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","// comment {{{","a {{{","\t\tdeeper","int main() {","        y();","    if (x) {","int main() {","        y();","x {{{1","a {{{","    }","// comment {{{","w }}}1","\t\tdeeper","y {{{2","plain","   ","    if (x) {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"^#\"?\">2\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","b }}}","# hash","    if (x) {","// comment {{{","int main() {","y {{{2","}","// comment {{{","\tindented","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","# hash","a {{{","    if (x) {","# hash","plain","int main() {","\tindented","\tindented","plain","plain","z }}}2","}","y {{{2","}","  text }}}","    }","\tindented"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"[{][{][{]\"?\">1\":getline(v:lnum)=~#\"[}][}][}]\"?\"<1\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","}","x {{{1","    if (x) {","x {{{1","z }}}2","   ","        y();","z }}}2","    }","\t\tdeeper","    }","  text }}}","# hash","w }}}1","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'indent(v:lnum)/&sw'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 10,16s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","int main() {","y {{{2","x {{{1","int main() {","w }}}1","z }}}2","","w }}}1","a {{{","plain","w }}}1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","\t\tdeeper","        y();","    }","// comment {{{","    if (x) {","        y();","plain","z }}}2","plain","  # hash2","plain","\tindented","        y();","        y();"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","\tindented","y {{{2","        y();","// comment {{{","# hash","   ","w }}}1","y {{{2","\t\tdeeper","plain","        y();","","int main() {","// comment {{{","  text }}}","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","","z }}}2","  # hash2","\t\tdeeper","int main() {","        y();","    if (x) {","w }}}1","        y();","x {{{1","    if (x) {","        y();"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","  # hash2","y {{{2","b }}}","\t\tdeeper","  # hash2","}","a {{{","}","","    if (x) {","// comment {{{","","x {{{1","        y();","plain","# hash","x {{{1","   ","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%2?\"a1\":\"s1\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 18G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tindented","    if (x) {","w }}}1","y {{{2","x {{{1","        y();","w }}}1","# hash","        y();","b }}}","// comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","int main() {","   ","// comment {{{","        y();","\t\tdeeper","// comment {{{","b }}}","w }}}1","z }}}2","int main() {","        y();","# hash","}","a {{{","}","z }}}2","# hash","plain",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","// comment {{{","z }}}2","   ","z }}}2","        y();","y {{{2","        y();","w }}}1","plain","w }}}1","int main() {","","\t\tdeeper","# hash","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","b }}}","x {{{1","# hash","x {{{1","\t\tdeeper","a {{{","y {{{2","// comment {{{","b }}}","plain","        y();","# hash","","y {{{2","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x {{{1","y {{{2","  # hash2","        y();","a {{{","}","\t\tdeeper","    }","","   ","\tindented","\tindented","        y();","z }}}2","z }}}2","  text }}}","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'indent(v:lnum)/&sw'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t\tdeeper","w }}}1","b }}}","","\tindented","        y();","        y();","// comment {{{","\t\tdeeper","","    }","w }}}1","y {{{2","# hash","    }","","plain","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","int main() {","b }}}","w }}}1","  text }}}","w }}}1","\t\tdeeper","","}","w }}}1","        y();","        y();","w }}}1","x {{{1","// comment {{{","\tindented","w }}}1","int main() {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","int main() {","\tindented","plain","y {{{2","        y();","\t\tdeeper","\tindented","}","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = '0'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    }","        y();","plain","w }}}1","  text }}}","y {{{2","        y();","a {{{","  # hash2","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","    if (x) {","   ","z }}}2","a {{{","x {{{1","// comment {{{","plain","// comment {{{",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"^\\\\s*$\"?\"-1\":indent(v:lnum)/&sw'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tindented","\tindented","x {{{1","        y();","}","b }}}","}","y {{{2","   ","// comment {{{","# hash","","","// comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tindented","y {{{2","    }","w }}}1","// comment {{{","","  # hash2","  # hash2","   ","\t\tdeeper","","        y();","x {{{1","y {{{2","a {{{","x {{{1","}","x {{{1","// comment {{{","x {{{1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%4==1?\">1\":v:lnum%4==0?\"<1\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","# hash","w }}}1","\tindented","// comment {{{","// comment {{{","b }}}","   ","// comment {{{","// comment {{{","w }}}1","plain","w }}}1","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","        y();","","    if (x) {","}","int main() {","int main() {","y {{{2","int main() {","    }","x {{{1","int main() {","  # hash2","z }}}2","# hash","z }}}2","# hash","\tindented","    }","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 19G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","w }}}1","b }}}","        y();","b }}}","\tindented","    if (x) {","","plain","  # hash2","    }","a {{{","x {{{1","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'indent(v:lnum)/&sw'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","}","plain","x {{{1","x {{{1","// comment {{{","    if (x) {","    if (x) {","  # hash2","   ","z }}}2","z }}}2","int main() {","z }}}2","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"^#\"?\">2\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","   ","  text }}}","a {{{","  # hash2","\tindented","    if (x) {","b }}}","\tindented","b }}}","z }}}2","  text }}}","    if (x) {","y {{{2","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 5,6s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","plain","plain","\t\tdeeper","}","    if (x) {","int main() {","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x {{{1","z }}}2","\tindented","# hash","\tindented","z }}}2","\tindented","\tindented","y {{{2","z }}}2","plain","    }","plain","// comment {{{","y {{{2","  # hash2","  text }}}","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 6,11s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ","plain","\tindented","        y();","    if (x) {","","plain","    if (x) {","        y();","}","b }}}","  text }}}","z }}}2","\t\tdeeper","b }}}","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","}","  # hash2","","b }}}","// comment {{{","z }}}2","\t\tdeeper","        y();","\t\tdeeper","# hash","  # hash2","   ","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = '\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t\tdeeper","y {{{2","    }","w }}}1","# hash","   ","x {{{1","y {{{2","    }","b }}}","   ","x {{{1","","int main() {","int main() {","    }","\tindented","        y();","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","y {{{2","  text }}}","int main() {","a {{{","y {{{2","z }}}2","    }","y {{{2","int main() {","  # hash2","# hash","   ","w }}}1","plain"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","    }","  text }}}","a {{{","x {{{1","    }","w }}}1","a {{{","z }}}2","}","        y();","a {{{","    if (x) {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 2,10s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 8,8s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","x {{{1","y {{{2","y {{{2","# hash","    if (x) {","    }","  text }}}","\t\tdeeper","# hash","int main() {","y {{{2","}","        y();","    if (x) {","  # hash2","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","z }}}2","  text }}}","z }}}2","// comment {{{","// comment {{{","        y();","\tindented","// comment {{{","# hash","\t\tdeeper","z }}}2","  text }}}","        y();","a {{{","\t\tdeeper","    if (x) {","    }","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","\tindented","int main() {","b }}}","\t\tdeeper","","w }}}1","  # hash2","","        y();","        y();","  text }}}","b }}}","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    }","   ","}","  text }}}","plain","  text }}}","int main() {","\t\tdeeper","","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'foldlevel(v:lnum-1)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","plain","y {{{2","  # hash2","# hash","z }}}2","// comment {{{","a {{{","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 5,6s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","y {{{2","w }}}1","int main() {","\tindented","plain","a {{{","w }}}1","  # hash2","    if (x) {","   ","# hash","int main() {","a {{{","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 10,13s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","w }}}1","\tindented","  # hash2","\tindented","\t\tdeeper","  # hash2","b }}}","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 6,8s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","\t\tdeeper","    }","x {{{1","x {{{1","  text }}}","y {{{2","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","z }}}2","a {{{","\t\tdeeper","a {{{","// comment {{{","   ","    if (x) {","# hash","   ","        y();","// comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    }","plain","\t\tdeeper","// comment {{{","y {{{2","// comment {{{","}","b }}}","int main() {","   ","\t\tdeeper","# hash","\t\tdeeper","\tindented","x {{{1","  # hash2","w }}}1","// comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","   ","int main() {","   ","y {{{2","\t\tdeeper","","z }}}2","// comment {{{","    if (x) {","    }","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","b }}}","b }}}","  text }}}","plain","  text }}}","\tindented","  text }}}","","","a {{{","w }}}1","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 3,10s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x {{{1","","\t\tdeeper","","    }","int main() {","\t\tdeeper","","// comment {{{","a {{{","\tindented","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","y {{{2","\tindented","  text }}}","# hash","\t\tdeeper","w }}}1","","    if (x) {","int main() {","","    if (x) {","plain","// comment {{{","\t\tdeeper","# hash","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","z }}}2","  # hash2","}","z }}}2","# hash","}","   ","    if (x) {","y {{{2","// comment {{{","    }","# hash","b }}}","y {{{2","        y();","    }","# hash","  # hash2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 14G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x {{{1","\t\tdeeper","  text }}}","  text }}}","   ","  # hash2","\t\tdeeper","z }}}2","y {{{2","        y();","  # hash2","    }","   ","  # hash2","plain","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 1,12s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","    }","a {{{","x {{{1","w }}}1","    if (x) {","# hash","plain","  text }}}","}","    }","y {{{2","x {{{1","x {{{1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 13G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","}","        y();","}","int main() {","   ","# hash","\tindented","","\tindented","a {{{","z }}}2","  text }}}","}","}","b }}}","z }}}2","    }","\tindented","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t\tdeeper","  # hash2","        y();","z }}}2","y {{{2","int main() {","plain","        y();","    }","b }}}","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","","# hash","a {{{","# hash","\tindented","\t\tdeeper","// comment {{{","   ","  text }}}","        y();","// comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x {{{1","plain","\tindented","a {{{","int main() {","x {{{1","   ","}","// comment {{{","}","        y();","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\tindented","w }}}1","   ","z }}}2","\tindented","        y();","a {{{","    if (x) {","","a {{{","w }}}1","    }","x {{{1","b }}}","// comment {{{","  text }}}","int main() {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","a {{{","// comment {{{","a {{{","    if (x) {","# hash","}","# hash","    if (x) {","z }}}2",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","z }}}2","int main() {","}","// comment {{{","\t\tdeeper","# hash","z }}}2","x {{{1","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","  text }}}","  # hash2","y {{{2","}","b }}}","z }}}2","\tindented","z }}}2","\tindented","   ","plain"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%2?\"a1\":\"s1\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 1,10s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  text }}}","a {{{","}","   ","  text }}}","y {{{2","    if (x) {","\t\tdeeper","a {{{","y {{{2","int main() {","plain","w }}}1","    if (x) {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","z }}}2","    if (x) {","  # hash2","        y();","  text }}}","int main() {","  text }}}","y {{{2","  text }}}","# hash","y {{{2","x {{{1"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","y {{{2","    if (x) {","// comment {{{","// comment {{{","    if (x) {","b }}}","  text }}}","a {{{","\t\tdeeper","  # hash2","y {{{2","# hash","# hash","w }}}1","int main() {","","int main() {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","\tindented","        y();","\tindented","\t\tdeeper","a {{{","  # hash2","w }}}1","y {{{2","","plain","    }","y {{{2","    }","  # hash2","  text }}}","   ","int main() {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","        y();","\tindented","# hash","","","plain","\tindented","x {{{1","a {{{","}","a {{{","b }}}","   ","    }","z }}}2","  text }}}","    if (x) {","","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'getline(v:lnum)=~#\"[{][{][{]\"?\">1\":getline(v:lnum)=~#\"[}][}][}]\"?\"<1\":\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 16G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t\tdeeper","int main() {","\t\tdeeper","\tindented","plain","w }}}1","w }}}1","x {{{1","int main() {","  # hash2","int main() {","plain","    if (x) {","plain","   ","z }}}2","\tindented","\tindented","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%5==0'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 9,16s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["w }}}1","y {{{2","  # hash2","x {{{1","\tindented","  text }}}","  text }}}","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 1,8s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ","   ","  text }}}","   ","x {{{1","","   ","y {{{2","b }}}","\t\tdeeper","    }","# hash","}","b }}}","\tindented","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","int main() {","\tindented","z }}}2","x {{{1","    if (x) {","z }}}2","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'v:lnum%2?\"a1\":\"s1\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 3,8s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","}","        y();","// comment {{{","    if (x) {","b }}}","z }}}2","int main() {","        y();","        y();","y {{{2","z }}}2","","// comment {{{","","// comment {{{","x {{{1","}","b }}}","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 4,5s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    }","    if (x) {","z }}}2","z }}}2","   ","  text }}}","w }}}1","","# hash","w }}}1","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["    if (x) {","    }","plain","}","   ","  # hash2","    }","w }}}1","x {{{1","y {{{2","y {{{2","y {{{2","b }}}","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = '\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zE" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 4,11s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t\tdeeper","z }}}2","  text }}}","b }}}","// comment {{{","    }","b }}}","\t\tdeeper","","        y();","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["# hash","b }}}","    }","}","\t\tdeeper","y {{{2","int main() {","// comment {{{","\t\tdeeper","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","a {{{","        y();","int main() {","\tindented","// comment {{{","plain","  text }}}","// comment {{{","  # hash2","w }}}1","","   ","b }}}","z }}}2","plain","// comment {{{","b }}}","int main() {","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 12G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 5,16s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","b }}}","\tindented","x {{{1","// comment {{{","  text }}}","","  # hash2","  # hash2","int main() {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 1,4s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 3,6s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 3,9s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","    }","# hash","// comment {{{","","  text }}}","z }}}2","plain","\tindented","a {{{","w }}}1","}","","a {{{","","\tindented","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["\t\tdeeper","// comment {{{","\tindented","b }}}","    if (x) {","    if (x) {","        y();","}","# hash","b }}}","z }}}2","int main() {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  text }}}","x {{{1","\tindented","","// comment {{{","  text }}}","        y();","z }}}2","plain","# hash","  # hash2","a {{{","z }}}2","plain","  # hash2","int main() {","\tindented","b }}}","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zv" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["}","","    if (x) {","// comment {{{","int main() {","   ","int main() {","  text }}}","        y();","plain","# hash"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = '\"=\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","    if (x) {","  text }}}","    if (x) {","x {{{1","    }","z }}}2","}","y {{{2","\t\tdeeper","}","   ","a {{{","z }}}2","  text }}}","int main() {","w }}}1","  # hash2","b }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  # hash2","\t\tdeeper","# hash","\t\tdeeper","        y();","    }","x {{{1","int main() {","  text }}}","w }}}1","a {{{","        y();","int main() {","}","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zj" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 11G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","\t\tdeeper","y {{{2","    }","x {{{1","        y();","# hash","        y();"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 3,8s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zi" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["z }}}2","b }}}","}","y {{{2","w }}}1","    }","\tindented","   ","y {{{2","int main() {","    if (x) {","    if (x) {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","a {{{","w }}}1","        y();","  # hash2","// comment {{{","        y();","\t\tdeeper","// comment {{{","int main() {","a {{{","plain"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! S" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","    if (x) {","}","int main() {","// comment {{{","b }}}","    }","  text }}}","}","b }}}","    if (x) {","z }}}2","   ","plain","\t\tdeeper","w }}}1","y {{{2","// comment {{{","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = '0'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! <<" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{","        y();","  text }}}","\t\tdeeper","  # hash2","  text }}}","x {{{1","}","a {{{","a {{{","int main() {","int main() {","x {{{1","\tindented","    }","}","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=8" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 7,13s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 9G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x {{{1","    if (x) {","a {{{","    if (x) {","    }","x {{{1","# hash","","    if (x) {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","y {{{2","x {{{1","\t\tdeeper","int main() {","    }","y {{{2","   ","w }}}1","  text }}}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 9,9s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x {{{1","w }}}1","// comment {{{","plain","    }","int main() {","","int main() {","        y();","    }"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 4,5s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! [z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["  text }}}","","w }}}1","        y();","y {{{2","    }","  # hash2","\t\tdeeper","\t\tdeeper","\t\tdeeper","    }","b }}}","        y();","  text }}}","int main() {","plain","    if (x) {","// comment {{{","w }}}1","        y();"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "let &fde = 'foldlevel(v:lnum-1)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdm=expr" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 10,14s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zn" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["x {{{1","z }}}2","y {{{2","a {{{","plain","a {{{","y {{{2","","plain","        y();","\t\tdeeper","plain","\tindented","\tindented","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 8,9s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 11,13s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 10G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["","int main() {","    if (x) {","a {{{","w }}}1","int main() {","// comment {{{","    if (x) {","a {{{","int main() {","        y();","plain","\tindented","z }}}2","// comment {{{","    if (x) {","\t\tdeeper","  # hash2","\t\tdeeper"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! >j" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! A }}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zo" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","  # hash2","","x {{{1","b }}}","# hash","z }}}2","    if (x) {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \\<C-r>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zA" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zN" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 4G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["int main() {","a {{{","   ","// comment {{{","","a {{{","    }","  text }}}","y {{{2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 1,2s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["// comment {{{","// comment {{{","b }}}","# hash","y {{{2","}","// comment {{{","    }","w }}}1","    }","y {{{2","        y();","# hash","\tindented","}","w }}}1","int main() {","    if (x) {"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 5,9s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! u" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2dd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 7,12s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["b }}}","plain","y {{{2","}","    }","    }","    }","a {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "silent 2,4s/$/ {{{/" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 7G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Ax {{{1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ","int main() {","   ","plain","plain","    }","plain","// comment {{{","// comment {{{","    }","a {{{","a {{{","\tindented","   ","plain","\tindented","\t\tdeeper","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=indent" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 15G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zO" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zc" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=3" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! za" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 6G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["plain","y {{{2","\t\tdeeper","        y();","    if (x) {","z }}}2","y {{{2","\tindented","x {{{1","z }}}2","}","a {{{","\t\tdeeper","plain"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zk" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gUU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 1G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["   ","# hash","}","","// comment {{{","a {{{","        y();","a {{{","# hash","z }}}2","# hash","  # hash2","a {{{","}"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldlevel(v:val)")) . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldclosedend(v:val)"))
endfunction
try | execute "set fdm=marker" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdi=#x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! ]z" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdl=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=1" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fml=0" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fdn=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 8G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=2" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set sw=4" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
