set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vkd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vlhd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj:s/a/b/\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjc\<Esc>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vG$d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! VGd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vggd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjS" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlhOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<Tab>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<C-o>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgUx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjg~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgux" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vkd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vlhd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj:s/a/b/\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjc\<Esc>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vG$d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! VGd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vggd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjS" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlhOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<Tab>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<C-o>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgUx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjg~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgux" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vkd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vlhd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj:s/a/b/\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjc\<Esc>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vG$d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! VGd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vggd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjS" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlhOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<Tab>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<C-o>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgUx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjg~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgux" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vkd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vlhd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj:s/a/b/\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjc\<Esc>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vG$d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! VGd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vggd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjS" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlhOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<Tab>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<C-o>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgUx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjg~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgux" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vkd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vlhd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj:s/a/b/\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjc\<Esc>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vG$d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! VGd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vggd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjS" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlhOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<Tab>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<C-o>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgUx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjg~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgux" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vkd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vlhd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj:s/a/b/\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjc\<Esc>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vG$d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! VGd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vggd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjS" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlhOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<Tab>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<C-o>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgUx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjg~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgux" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vkd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vlhd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj:s/a/b/\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjc\<Esc>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vG$d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! VGd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vggd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjS" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlhOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<Tab>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<C-o>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgUx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjg~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgux" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vkd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vlhd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj:s/a/b/\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjc\<Esc>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vG$d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! VGd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vggd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjS" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlhOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<Tab>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<C-o>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgUx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjg~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["y {{{2","; hash","b }}}","int main() {","y {{{2","   ","x"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgux" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vkd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vlhd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj:s/a/b/\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjc\<Esc>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vG$d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! VGd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vggd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjS" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlhOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<Tab>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<C-o>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgUx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjg~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgux" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vkd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vlhd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj:s/a/b/\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjc\<Esc>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vG$d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! VGd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vggd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjS" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlhOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<Tab>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<C-o>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgUx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjg~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgux" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vkd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vlhd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj:s/a/b/\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjc\<Esc>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vG$d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! VGd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vggd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjS" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlhOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<Tab>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<C-o>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgUx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjg~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgux" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vkd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vlhd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj:s/a/b/\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjc\<Esc>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vG$d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! VGd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vggd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjS" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlhOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<Tab>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<C-o>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgUx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjg~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgux" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vkd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vlhd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj:s/a/b/\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjc\<Esc>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vG$d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! VGd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vggd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjS" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlhOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<Tab>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<C-o>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgUx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjg~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgux" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vkd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vlhd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj:s/a/b/\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjc\<Esc>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vG$d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! VGd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vggd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjS" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlhOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<Tab>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<C-o>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgUx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjg~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgux" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vkd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vlhd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj:s/a/b/\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjc\<Esc>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vG$d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! VGd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vggd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjS" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlhOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<Tab>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<C-o>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgUx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjg~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgux" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vkd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vlhd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj:s/a/b/\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjc\<Esc>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vG$d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! VGd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vggd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjS" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlhOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<Tab>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<C-o>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgUx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjg~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a","b {{{","c","d }}}","e","f"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgux" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vkd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vlhd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj:s/a/b/\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjc\<Esc>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vG$d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! VGd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vggd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjS" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlhOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<Tab>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<C-o>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgUx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjg~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgux" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vkd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vlhd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj:s/a/b/\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjc\<Esc>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vG$d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! VGd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vggd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjS" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlhOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<Tab>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<C-o>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgUx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjg~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 2G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgux" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vkd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vlhd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj:s/a/b/\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjc\<Esc>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vG$d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! VGd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vggd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjS" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlhOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<Tab>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<C-o>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgUx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjg~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 3G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgux" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vkd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vlhd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj:s/a/b/\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjc\<Esc>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vG$d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! VGd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vggd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjS" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlhOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<Tab>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<C-o>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgUx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjg~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgux" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vkd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vlhd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj:s/a/b/\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjc\<Esc>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vG$d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! VGd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vggd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjS" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlhOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<Tab>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<C-o>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgUx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjg~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! 5G" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgux" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vkd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vlhd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj:s/a/b/\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjc\<Esc>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vG$d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! VGd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vggd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjS" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlhOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<Tab>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<C-o>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgUx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjg~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! gg$" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgux" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vkd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vlhd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj:s/a/b/\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjc\<Esc>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vG$d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! VGd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vggd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjS" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlhOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<Tab>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<C-o>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgUx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjg~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgux" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjy" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vkd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vlhd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vj>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjU" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj:s/a/b/\<CR>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjc\<Esc>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! Vjjd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vG$d" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! VGd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vggd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjS" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjC" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjD" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlOx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlhOd" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlY" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<C-v>jlX" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<Tab>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vj\<C-o>x" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgUx" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjg~" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgJ" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=4 noet so=0 nonumber report=9999
call setline(1, ["a {{{1","b","c }}}1","d","e {{{1","f","g }}}1"])
set fdm=marker
let g:r=[]
function! S() abort
  return string(getline(1,"$")) . " " . line(".") . "/" . col(".") . "/" . winsaveview().curswant . " " . mode() . string(map(range(1,line("$")),"foldclosed(v:val)")) . string(getreg('"')) . getregtype('"') . string(getpos("'<")[1:2]) . string(getpos("'>")[1:2])
endfunction
try | execute "normal! gg" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! vjgux" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! \<Esc>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
