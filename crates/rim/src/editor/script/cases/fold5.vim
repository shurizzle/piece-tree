set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   * star text","x }}} close","  // {{{2 marked","plain {{{","alpha","\"quote comment {{{","  /*","  // {{{2 marked","  beta gamma","/* comment */","","x }}} close","int f() { /* {{{ */","  /*","y {{{1 lvl"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["/* comment */","/* comment */","   */","# hash {{{ open","// line comment","tab\there","  // {{{2 marked","// line comment","/* comment */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["alpha","日本語","# hash {{{ open","\tdelta","   */","x }}} close","   */","int f() { /* {{{ */","# hash {{{ open","/* comment */","int f() { /* {{{ */","int f() { /* {{{ */","/* comment */","  beta gamma","   * star text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  beta gamma","/* comment */","日本語","// line comment","","  /*","\"quote comment {{{","x }}} close","plain {{{","x }}} close","plain {{{","   * star text","\"quote comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["# hash {{{ open","plain {{{","日本語","x }}} close","   ","# hash {{{ open","   * star text","tab\there","\tdelta"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  /*","日本語","x }}} close","   * star text","\"quote comment {{{","  // {{{2 marked"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\"quote comment {{{","int f() { /* {{{ */","# hash {{{ open","int f() { /* {{{ */","   * star text","   */","int f() { /* {{{ */","y {{{1 lvl","   ","","y {{{1 lvl","tab\there","/* comment */","  // {{{2 marked"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   * star text","int f() { /* {{{ */","   * star text","   */","# hash {{{ open","  // {{{2 marked","/* comment */","ctrl\x01char","alpha","int f() { /* {{{ */","tab\there","   * star text","# hash {{{ open","   * star text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "9,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   ","plain {{{","/* comment */","// line comment","x }}} close","int f() { /* {{{ */","   */","\tdelta","z }}}2","/* comment */","日本語","ctrl\x01char","plain {{{","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["/* comment */","  beta gamma","   ","","# hash {{{ open","/* comment */","int f() { /* {{{ */","// line comment","tab\there"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   * star text","z }}}2","","tab\there","x }}} close","  beta gamma","tab\there","日本語","   */","","   */","tab\there"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "10,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\tdelta","x }}} close","alpha","y {{{1 lvl","","# hash {{{ open","ctrl\x01char","日本語","tab\there","   ","# hash {{{ open","  // {{{2 marked","ctrl\x01char","y {{{1 lvl","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '%s;'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["# hash {{{ open","   */","int f() { /* {{{ */","   */","   ","int f() { /* {{{ */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["int f() { /* {{{ */","  beta gamma","  /*","int f() { /* {{{ */","   * star text","   ","   */","   */","int f() { /* {{{ */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["alpha","   * star text","tab\there","\"quote comment {{{","","tab\there"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\"quote comment {{{","\tdelta","   */","alpha","z }}}2","ctrl\x01char","   */","  // {{{2 marked","int f() { /* {{{ */","   */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "9,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '%s;'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["alpha","# hash {{{ open","z }}}2","\tdelta","y {{{1 lvl","int f() { /* {{{ */","  beta gamma"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\"quote comment {{{","   ","/* comment */","日本語","/* comment */","z }}}2","/* comment */","\tdelta","日本語","// line comment"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   ","alpha","z }}}2","\tdelta","# hash {{{ open","日本語","int f() { /* {{{ */","int f() { /* {{{ */","x }}} close","  // {{{2 marked","x }}} close","  beta gamma","   ","   */","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["y {{{1 lvl","/* comment */","   ","alpha","  // {{{2 marked","# hash {{{ open","\tdelta","ctrl\x01char","  beta gamma","\tdelta","","plain {{{","日本語"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "8,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["日本語","y {{{1 lvl","x }}} close","  /*","   */","# hash {{{ open","日本語","x }}} close"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "6,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  beta gamma","int f() { /* {{{ */","int f() { /* {{{ */","x }}} close","alpha","z }}}2","int f() { /* {{{ */","   */","日本語"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"x\\ty\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  beta gamma","x }}} close","x }}} close","# hash {{{ open","  beta gamma","alpha","\"quote comment {{{","int f() { /* {{{ */","   ","","# hash {{{ open","   */","\"quote comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   */","/* comment */","\"quote comment {{{","x }}} close","   */","\tdelta","\"quote comment {{{","/* comment */","  /*","/* comment */","// line comment"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  beta gamma","  beta gamma","tab\there","plain {{{","ctrl\x01char","x }}} close","","\tdelta"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '\"x\\ty\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\"quote comment {{{","   */","  // {{{2 marked","  beta gamma","  beta gamma","// line comment","/* comment */","plain {{{","  // {{{2 marked","y {{{1 lvl","// line comment","tab\there"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["x }}} close","int f() { /* {{{ */","z }}}2","ctrl\x01char","y {{{1 lvl","plain {{{","  // {{{2 marked","   ","alpha","   */","\"quote comment {{{","  /*","tab\there",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "2,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  /*","   * star text","  beta gamma","int f() { /* {{{ */","  /*","  beta gamma","// line comment","   */","x }}} close","","\tdelta","z }}}2","# hash {{{ open","y {{{1 lvl","tab\there"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '\"\\<C-a>x\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["alpha","  beta gamma","z }}}2","   * star text","","y {{{1 lvl","tab\there","   ","# hash {{{ open","\tdelta","   */","/* comment */","   ","   * star text","int f() { /* {{{ */","# hash {{{ open"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["z }}}2","   ","x }}} close","// line comment","# hash {{{ open","x }}} close","alpha","/* comment */","ctrl\x01char","日本語","/* comment */","","   * star text","plain {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "12,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["alpha","","   ","z }}}2","  beta gamma","// line comment","alpha","  beta gamma","ctrl\x01char","  /*","int f() { /* {{{ */","x }}} close","y {{{1 lvl","\"quote comment {{{","// line comment"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   ","   ","  /*","int f() { /* {{{ */","y {{{1 lvl","  beta gamma","","/* comment */","y {{{1 lvl","","   */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["plain {{{","日本語","ctrl\x01char","日本語","/* comment */","y {{{1 lvl","alpha"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '%s;'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '%s;'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["ctrl\x01char","alpha","plain {{{","// line comment","   */","   */","\tdelta","alpha","\tdelta","x }}} close","日本語"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\\<C-a>x\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["plain {{{","\tdelta","","  /*","# hash {{{ open","tab\there","z }}}2","y {{{1 lvl","alpha","y {{{1 lvl","y {{{1 lvl","/* comment */","  // {{{2 marked"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '\"\\<C-a>x\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\tdelta","ctrl\x01char","ctrl\x01char","  // {{{2 marked","  // {{{2 marked","tab\there","z }}}2","z }}}2","  /*","z }}}2","int f() { /* {{{ */","plain {{{","日本語","  /*","   */","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "11,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  beta gamma","int f() { /* {{{ */","   ","plain {{{","\tdelta","# hash {{{ open","// line comment"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"x\\ty\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\"quote comment {{{","# hash {{{ open","/* comment */","tab\there","ctrl\x01char","  // {{{2 marked","","x }}} close","","\tdelta","// line comment","// line comment","# hash {{{ open","x }}} close","/* comment */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["int f() { /* {{{ */","   */","alpha","","int f() { /* {{{ */","x }}} close","// line comment"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   ","   * star text","","tab\there","int f() { /* {{{ */","z }}}2","/* comment */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["int f() { /* {{{ */","plain {{{","alpha","  beta gamma","/* comment */","y {{{1 lvl","plain {{{","z }}}2","ctrl\x01char","  // {{{2 marked","日本語","  // {{{2 marked","ctrl\x01char","  beta gamma","// line comment"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '%s;'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["alpha","/* comment */","# hash {{{ open","   ","   */","// line comment","z }}}2","\tdelta","x }}} close","// line comment","y {{{1 lvl","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "8,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["// line comment","  // {{{2 marked","alpha","int f() { /* {{{ */","# hash {{{ open","日本語","\"quote comment {{{","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["ctrl\x01char","   ","   * star text","alpha","tab\there","alpha","y {{{1 lvl","   ","  /*"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   */","\"quote comment {{{","\"quote comment {{{","","  // {{{2 marked","","x }}} close","ctrl\x01char","plain {{{","   * star text","ctrl\x01char","日本語","y {{{1 lvl","y {{{1 lvl"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '%s;'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["z }}}2","   ","\"quote comment {{{","x }}} close","\tdelta","int f() { /* {{{ */","alpha","ctrl\x01char","ctrl\x01char","// line comment","ctrl\x01char"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["/* comment */","  // {{{2 marked","  /*","   * star text","ctrl\x01char","\"quote comment {{{","/* comment */","日本語","   ","ctrl\x01char","  beta gamma","x }}} close"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["ctrl\x01char","\tdelta","  beta gamma","\tdelta","\"quote comment {{{","   */","  // {{{2 marked","plain {{{","tab\there","\tdelta","  // {{{2 marked","   * star text","","y {{{1 lvl","   */","   * star text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["日本語","plain {{{","  // {{{2 marked","y {{{1 lvl","/* comment */","// line comment","   ","int f() { /* {{{ */","/* comment */","plain {{{","\"quote comment {{{","ctrl\x01char","x }}} close"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "5,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["tab\there","   * star text","# hash {{{ open","   */","日本語","","// line comment","   * star text","z }}}2","x }}} close","plain {{{","   * star text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["z }}}2","# hash {{{ open","","   */","\tdelta","   */","# hash {{{ open"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'repeat(\"ab\", 3)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["alpha","ctrl\x01char","tab\there","   */","  // {{{2 marked","","plain {{{","# hash {{{ open","x }}} close","\tdelta","\"quote comment {{{","y {{{1 lvl"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["tab\there","\"quote comment {{{","z }}}2","  beta gamma","// line comment","plain {{{","   ","y {{{1 lvl","  // {{{2 marked","/* comment */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["日本語","","   ","日本語","// line comment","\"quote comment {{{","","\"quote comment {{{","  /*","   ","  /*","/* comment */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"x\\ty\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   */","ctrl\x01char","   * star text","  // {{{2 marked","x }}} close","  beta gamma","tab\there"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'repeat(\"ab\", 3)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   ","   */","  // {{{2 marked","// line comment","  beta gamma","alpha","int f() { /* {{{ */","/* comment */","   */","z }}}2","   */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["ctrl\x01char","int f() { /* {{{ */","  // {{{2 marked","alpha","tab\there","int f() { /* {{{ */","\"quote comment {{{","x }}} close"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  /*","y {{{1 lvl","  // {{{2 marked","","y {{{1 lvl","z }}}2","  // {{{2 marked","  /*","  // {{{2 marked","   * star text","alpha","// line comment","  /*","ctrl\x01char"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'repeat(\"ab\", 3)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["日本語","tab\there","\"quote comment {{{","  beta gamma","   * star text","plain {{{","alpha","   ","z }}}2","  beta gamma","\"quote comment {{{","alpha","// line comment","// line comment"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "8,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["日本語","日本語","日本語","// line comment","alpha","  // {{{2 marked","\"quote comment {{{","plain {{{","// line comment","\tdelta","# hash {{{ open","// line comment","","tab\there","x }}} close"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["","y {{{1 lvl","// line comment","// line comment","   ","y {{{1 lvl","\"quote comment {{{","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\\<C-a>x\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\"quote comment {{{","// line comment","// line comment","# hash {{{ open","ctrl\x01char","   * star text","  beta gamma","// line comment","tab\there","/* comment */","x }}} close","  // {{{2 marked","","日本語"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   ","x }}} close","alpha","  beta gamma","日本語","x }}} close","int f() { /* {{{ */","   * star text","ctrl\x01char","\"quote comment {{{","# hash {{{ open","日本語","tab\there"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "7,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"x\\ty\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["","\tdelta","# hash {{{ open","z }}}2","/* comment */","# hash {{{ open","x }}} close","  beta gamma","   */","  // {{{2 marked",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '\"\\<C-a>x\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\\<C-a>x\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  /*","   */","\tdelta","ctrl\x01char","   */","\tdelta","y {{{1 lvl","   */","z }}}2","","/* comment */","x }}} close","  // {{{2 marked","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["","int f() { /* {{{ */","# hash {{{ open","  beta gamma","\"quote comment {{{","  beta gamma","日本語","  /*","   */","   */","   * star text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'repeat(\"ab\", 3)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   ","\tdelta","\"quote comment {{{","# hash {{{ open","  beta gamma","   */","x }}} close"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["plain {{{","plain {{{","ctrl\x01char","y {{{1 lvl","\"quote comment {{{","日本語","\"quote comment {{{","  beta gamma","/* comment */","x }}} close","int f() { /* {{{ */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["tab\there","\"quote comment {{{","x }}} close","   * star text","/* comment */","/* comment */","z }}}2","alpha"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\\<C-a>x\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\\<C-a>x\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["alpha","","tab\there","   */","","# hash {{{ open","# hash {{{ open","日本語","x }}} close","/* comment */","alpha","  beta gamma","// line comment","int f() { /* {{{ */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["# hash {{{ open","  /*","x }}} close","\"quote comment {{{","alpha","  beta gamma","","// line comment","","   */",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '\"\\<C-a>x\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\tdelta","y {{{1 lvl","/* comment */","  /*","int f() { /* {{{ */","alpha","   */","int f() { /* {{{ */","  /*","  beta gamma"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   * star text","  // {{{2 marked","// line comment","ctrl\x01char","   */","\"quote comment {{{","   ","alpha","ctrl\x01char","ctrl\x01char","// line comment"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["日本語","ctrl\x01char","日本語","日本語","int f() { /* {{{ */","  /*","\"quote comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\\<C-a>x\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["alpha","tab\there","/* comment */","日本語","/* comment */","  // {{{2 marked","   */","y {{{1 lvl","   * star text","int f() { /* {{{ */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\tdelta","  // {{{2 marked","x }}} close","   */","","日本語","  /*","alpha","日本語","  /*"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["y {{{1 lvl","日本語","日本語","  beta gamma","// line comment","plain {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["日本語","日本語","  beta gamma","   */","  /*","z }}}2","int f() { /* {{{ */","int f() { /* {{{ */","plain {{{","/* comment */","\"quote comment {{{","int f() { /* {{{ */","int f() { /* {{{ */","\"quote comment {{{","  // {{{2 marked"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\tdelta","z }}}2","\"quote comment {{{","/* comment */","","alpha"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'repeat(\"ab\", 3)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  beta gamma","ctrl\x01char","# hash {{{ open","alpha","int f() { /* {{{ */","  beta gamma","// line comment","// line comment","tab\there","   * star text","   * star text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "11,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"x\\ty\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  /*","# hash {{{ open","   */","  /*","x }}} close","  /*","   */",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\tdelta","","alpha","# hash {{{ open","   */","tab\there","\"quote comment {{{","   ","  // {{{2 marked","   ","x }}} close","tab\there"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"x\\ty\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  /*","  // {{{2 marked","plain {{{","日本語","y {{{1 lvl","plain {{{","// line comment","int f() { /* {{{ */","plain {{{","plain {{{","x }}} close","// line comment","   ","alpha","alpha"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   * star text","// line comment","  /*","int f() { /* {{{ */","int f() { /* {{{ */","   * star text","\tdelta","   * star text","\tdelta","日本語","ctrl\x01char","tab\there","   */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["/* comment */","x }}} close","int f() { /* {{{ */","","\"quote comment {{{","   */","\tdelta","\"quote comment {{{","# hash {{{ open","x }}} close","日本語","  /*","\tdelta"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "11,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  beta gamma","","// line comment","z }}}2","plain {{{","日本語","int f() { /* {{{ */","","z }}}2","// line comment","x }}} close"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["int f() { /* {{{ */","# hash {{{ open","/* comment */","  /*","  beta gamma","\"quote comment {{{","# hash {{{ open","  /*","\tdelta","  // {{{2 marked"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '%s;'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["ctrl\x01char","alpha","日本語","// line comment","","z }}}2","/* comment */","plain {{{","alpha","ctrl\x01char","# hash {{{ open","   * star text","alpha","alpha","tab\there"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["// line comment","日本語","y {{{1 lvl","/* comment */","   ","日本語","int f() { /* {{{ */","   */","日本語","y {{{1 lvl"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["","x }}} close","   ","int f() { /* {{{ */","z }}}2","  beta gamma","int f() { /* {{{ */","日本語","x }}} close","# hash {{{ open","ctrl\x01char","   * star text","","plain {{{","  // {{{2 marked"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["日本語","  /*","ctrl\x01char","z }}}2","plain {{{","ctrl\x01char","int f() { /* {{{ */","   */","","  /*","   ","tab\there","int f() { /* {{{ */","日本語","x }}} close"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'foldtext()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  /*","# hash {{{ open","x }}} close","int f() { /* {{{ */","z }}}2","","alpha","tab\there","alpha","// line comment","tab\there","\"quote comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "11,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["// line comment","int f() { /* {{{ */","z }}}2","x }}} close","y {{{1 lvl","  /*","日本語"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["alpha","x }}} close","   * star text","int f() { /* {{{ */","int f() { /* {{{ */","int f() { /* {{{ */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["alpha","ctrl\x01char","# hash {{{ open","","","int f() { /* {{{ */","alpha","tab\there","  /*","日本語","\"quote comment {{{","alpha","  /*","y {{{1 lvl","x }}} close",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["// line comment","/* comment */","// line comment","","ctrl\x01char","y {{{1 lvl","  // {{{2 marked","int f() { /* {{{ */","alpha"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["# hash {{{ open","tab\there","","# hash {{{ open","   * star text","// line comment","x }}} close","  // {{{2 marked"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["","plain {{{","   ","   * star text","x }}} close","   * star text","  beta gamma"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["z }}}2","alpha","  beta gamma","   * star text","# hash {{{ open","z }}}2","  /*","x }}} close","","ctrl\x01char","alpha","\"quote comment {{{","ctrl\x01char","# hash {{{ open","plain {{{","日本語"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"x\\ty\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\tdelta","日本語","   */","ctrl\x01char","int f() { /* {{{ */","// line comment","z }}}2","   * star text","  beta gamma","\tdelta","x }}} close","# hash {{{ open","z }}}2","x }}} close"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\\<C-a>x\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["","y {{{1 lvl","   */","y {{{1 lvl","\"quote comment {{{","z }}}2","  /*","  // {{{2 marked","\tdelta","   ","// line comment","ctrl\x01char"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\tdelta","plain {{{","# hash {{{ open","/* comment */","y {{{1 lvl","\tdelta","  // {{{2 marked","日本語","日本語","日本語","y {{{1 lvl"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["int f() { /* {{{ */","\tdelta","  // {{{2 marked","# hash {{{ open","# hash {{{ open","/* comment */","  /*","  // {{{2 marked","\"quote comment {{{","tab\there","alpha","   */","/* comment */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "13,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["z }}}2","int f() { /* {{{ */","  // {{{2 marked","\"quote comment {{{","  /*","/* comment */","z }}}2","plain {{{","  beta gamma","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["日本語","日本語","alpha","   ","  // {{{2 marked","\"quote comment {{{","   * star text","   ","\tdelta","\"quote comment {{{","# hash {{{ open","  // {{{2 marked","/* comment */","\tdelta","tab\there"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\tdelta","   ","\tdelta","","\tdelta","   * star text","z }}}2","\"quote comment {{{","  /*","  /*"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\tdelta","tab\there","tab\there","日本語","  // {{{2 marked","int f() { /* {{{ */","  /*","# hash {{{ open","z }}}2","y {{{1 lvl","// line comment","/* comment */","x }}} close"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["tab\there","   * star text","x }}} close","   * star text","x }}} close","日本語","ctrl\x01char","x }}} close"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  /*","# hash {{{ open","y {{{1 lvl","  /*","  /*","ctrl\x01char","   */","int f() { /* {{{ */","   ","plain {{{","// line comment","  // {{{2 marked"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'repeat(\"ab\", 3)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   ","plain {{{","x }}} close","y {{{1 lvl","  beta gamma","/* comment */","   */","   */","\"quote comment {{{","\tdelta","alpha"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["z }}}2","  beta gamma","   * star text","","/* comment */","// line comment","y {{{1 lvl","plain {{{","x }}} close","alpha","// line comment","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["ctrl\x01char","// line comment","\"quote comment {{{","/* comment */","  /*","  // {{{2 marked","ctrl\x01char","日本語","ctrl\x01char"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'repeat(\"ab\", 3)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["tab\there","plain {{{","  /*","# hash {{{ open","tab\there","z }}}2","plain {{{","/* comment */","  beta gamma","  // {{{2 marked"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   */","  // {{{2 marked","  beta gamma","alpha","\tdelta","  /*","// line comment","// line comment","int f() { /* {{{ */","   * star text","// line comment","/* comment */","  /*"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["y {{{1 lvl","/* comment */","z }}}2","  /*","  // {{{2 marked","ctrl\x01char","plain {{{","ctrl\x01char","alpha","\"quote comment {{{","   * star text","  /*","z }}}2","\tdelta","\tdelta"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["y {{{1 lvl","z }}}2","\"quote comment {{{","   ","/* comment */","\"quote comment {{{","  // {{{2 marked","日本語","# hash {{{ open"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["tab\there","tab\there","x }}} close","   */","# hash {{{ open","\tdelta"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["alpha","\tdelta","  beta gamma","x }}} close","   * star text","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["tab\there","  /*","x }}} close","/* comment */","z }}}2","// line comment","日本語"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["plain {{{","日本語","// line comment","   * star text","// line comment","y {{{1 lvl","// line comment","int f() { /* {{{ */","  // {{{2 marked","  beta gamma"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["tab\there","plain {{{","z }}}2","tab\there","   */","x }}} close","  // {{{2 marked","// line comment","int f() { /* {{{ */","int f() { /* {{{ */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  // {{{2 marked","// line comment","# hash {{{ open","# hash {{{ open","   ","\"quote comment {{{","y {{{1 lvl","// line comment","  /*","x }}} close","日本語","  // {{{2 marked"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '%s;'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["ctrl\x01char","int f() { /* {{{ */","alpha","// line comment","  // {{{2 marked","int f() { /* {{{ */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  /*","","tab\there","int f() { /* {{{ */","/* comment */","plain {{{","// line comment","plain {{{","int f() { /* {{{ */","  // {{{2 marked","  beta gamma","plain {{{","ctrl\x01char","\"quote comment {{{","plain {{{","  /*"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   * star text","/* comment */","// line comment","  /*","y {{{1 lvl","日本語","tab\there","z }}}2","/* comment */","\"quote comment {{{","y {{{1 lvl","ctrl\x01char","// line comment","  // {{{2 marked","\tdelta"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["","ctrl\x01char","tab\there","日本語","# hash {{{ open","","   ","ctrl\x01char"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["ctrl\x01char","   * star text","alpha","   * star text","# hash {{{ open","\"quote comment {{{","   * star text","plain {{{","int f() { /* {{{ */",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["int f() { /* {{{ */","","x }}} close","/* comment */","   * star text","ctrl\x01char","   * star text","   * star text","y {{{1 lvl","  beta gamma","tab\there","y {{{1 lvl","/* comment */","y {{{1 lvl","\tdelta"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '%s;'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   ","// line comment","   */","x }}} close","ctrl\x01char","  /*",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["/* comment */","   */","\"quote comment {{{","  /*","// line comment","  beta gamma","alpha","\"quote comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'repeat(\"ab\", 3)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  /*","/* comment */","int f() { /* {{{ */","z }}}2","   * star text","   ","tab\there","y {{{1 lvl","tab\there","\"quote comment {{{","plain {{{","# hash {{{ open","日本語"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["","// line comment","alpha","y {{{1 lvl","\tdelta","z }}}2","tab\there","# hash {{{ open","tab\there","plain {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["plain {{{","/* comment */","  /*","日本語","   * star text","// line comment","\"quote comment {{{","  // {{{2 marked","日本語","x }}} close","int f() { /* {{{ */","# hash {{{ open","   * star text","ctrl\x01char","tab\there","// line comment"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   ","x }}} close","/* comment */","   * star text","# hash {{{ open","日本語","   ","ctrl\x01char","  beta gamma","   */","ctrl\x01char"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  /*","   ","/* comment */","  /*","  /*","tab\there","plain {{{","int f() { /* {{{ */","   */","  beta gamma","   */","","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "12,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["alpha","  beta gamma","// line comment","plain {{{","alpha","   * star text","alpha","","/* comment */","tab\there"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   */","y {{{1 lvl","ctrl\x01char","ctrl\x01char","tab\there","\"quote comment {{{","y {{{1 lvl","y {{{1 lvl","# hash {{{ open","/* comment */","tab\there","# hash {{{ open","  /*"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   */","\tdelta","\"quote comment {{{","y {{{1 lvl","  // {{{2 marked","\tdelta","\tdelta","\tdelta","# hash {{{ open","   */","   */","alpha","\tdelta","\"quote comment {{{","  // {{{2 marked"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'repeat(\"ab\", 3)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["y {{{1 lvl","tab\there","# hash {{{ open","/* comment */","plain {{{","\tdelta","   */","plain {{{","   * star text","   ","日本語"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["# hash {{{ open","int f() { /* {{{ */","plain {{{","// line comment","z }}}2","# hash {{{ open","日本語","plain {{{","alpha","y {{{1 lvl",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["x }}} close","y {{{1 lvl","  // {{{2 marked","/* comment */","int f() { /* {{{ */","alpha","  beta gamma"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["ctrl\x01char","y {{{1 lvl","\tdelta","tab\there","tab\there","   * star text","tab\there","","","  // {{{2 marked","\"quote comment {{{","  beta gamma","y {{{1 lvl","// line comment","alpha"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"x\\ty\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  // {{{2 marked","// line comment","","","int f() { /* {{{ */","  // {{{2 marked","z }}}2","  /*","/* comment */","   ","  // {{{2 marked","plain {{{","   */","日本語","日本語"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "12,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '%s;'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  // {{{2 marked","  beta gamma","  /*","x }}} close","   * star text","\tdelta","\"quote comment {{{","alpha","  beta gamma","日本語","int f() { /* {{{ */","int f() { /* {{{ */","日本語","ctrl\x01char","int f() { /* {{{ */","\"quote comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["alpha","日本語","   * star text","plain {{{","   ","/* comment */","# hash {{{ open","日本語","# hash {{{ open","# hash {{{ open"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   */","  // {{{2 marked","   * star text","alpha","tab\there","\tdelta","x }}} close"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["/* comment */","  beta gamma","","z }}}2","\tdelta","   ","   */","\tdelta","   * star text","日本語","x }}} close"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\\<C-a>x\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\"quote comment {{{","  /*","y {{{1 lvl","alpha","  /*","日本語","plain {{{","\"quote comment {{{","ctrl\x01char","  beta gamma","\tdelta","int f() { /* {{{ */","// line comment"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "13,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["y {{{1 lvl","   ","  beta gamma","   * star text","   */","\tdelta","   */","","plain {{{","tab\there","ctrl\x01char","ctrl\x01char","// line comment","/* comment */","y {{{1 lvl"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  // {{{2 marked","tab\there","  beta gamma","z }}}2","/* comment */","// line comment","日本語","  /*","   */","ctrl\x01char","  beta gamma","   */","/* comment */","","  beta gamma","/* comment */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "12,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   ","   * star text","plain {{{","/* comment */","tab\there","alpha","","\"quote comment {{{","   */","  /*","y {{{1 lvl","   * star text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["# hash {{{ open","   ","\"quote comment {{{","// line comment","// line comment","   * star text","日本語","y {{{1 lvl","z }}}2","alpha","日本語"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'repeat(\"ab\", 3)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\\<C-a>x\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  /*","日本語","# hash {{{ open","  // {{{2 marked","ctrl\x01char","  /*","// line comment"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "6,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '%s;'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["/* comment */","ctrl\x01char","x }}} close","tab\there","  /*","日本語","plain {{{","ctrl\x01char","/* comment */","  // {{{2 marked","z }}}2","   * star text","","ctrl\x01char"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["tab\there","  // {{{2 marked","\tdelta","// line comment","/* comment */","   * star text","y {{{1 lvl","tab\there","alpha","   ","x }}} close"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'foldtext()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["tab\there","# hash {{{ open","  // {{{2 marked","alpha","# hash {{{ open","plain {{{","int f() { /* {{{ */","alpha","z }}}2","y {{{1 lvl","alpha"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["y {{{1 lvl","","  // {{{2 marked","日本語","// line comment","int f() { /* {{{ */","x }}} close","plain {{{","alpha","// line comment","   ","   * star text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   */","alpha","","alpha","  beta gamma","/* comment */","   * star text","alpha","x }}} close","\"quote comment {{{","/* comment */","plain {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '%s;'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'repeat(\"ab\", 3)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   ","","y {{{1 lvl","日本語","int f() { /* {{{ */","// line comment","tab\there","\tdelta"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"x\\ty\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["int f() { /* {{{ */","  /*","// line comment","// line comment","alpha","  beta gamma","\"quote comment {{{","ctrl\x01char","# hash {{{ open"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "6,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["plain {{{","int f() { /* {{{ */","日本語","   ","tab\there","tab\there","plain {{{","/* comment */","/* comment */","tab\there","","# hash {{{ open","plain {{{","/* comment */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["/* comment */","\tdelta","日本語","ctrl\x01char","alpha","// line comment","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["plain {{{","alpha","  beta gamma","ctrl\x01char","alpha","   ","  /*","","  // {{{2 marked","# hash {{{ open","z }}}2","# hash {{{ open"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["z }}}2","   ","   */","\"quote comment {{{","ctrl\x01char","  // {{{2 marked","\tdelta","\tdelta","/* comment */","alpha","  // {{{2 marked","z }}}2","/* comment */","x }}} close","   */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["日本語","/* comment */","int f() { /* {{{ */","tab\there","","  /*","plain {{{","   * star text","","   * star text","  // {{{2 marked","","   */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'repeat(\"ab\", 3)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["z }}}2","","z }}}2","日本語","  // {{{2 marked","# hash {{{ open","x }}} close","  beta gamma","  /*"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "4,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  /*","","","y {{{1 lvl","y {{{1 lvl","alpha"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\\<C-a>x\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["y {{{1 lvl","// line comment","","x }}} close","plain {{{","plain {{{","  // {{{2 marked","   * star text","  // {{{2 marked","\tdelta"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\\<C-a>x\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["日本語","int f() { /* {{{ */","","ctrl\x01char","z }}}2","\"quote comment {{{","  /*","# hash {{{ open","z }}}2","plain {{{","  beta gamma"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["// line comment","\tdelta","int f() { /* {{{ */","   ","","alpha","","日本語","   */","日本語"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "4,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  beta gamma","   ","/* comment */","/* comment */","// line comment","  beta gamma","  /*","z }}}2","  beta gamma","alpha","# hash {{{ open","\tdelta","   */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"x\\ty\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\\<C-a>x\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   ","","   * star text","日本語","\"quote comment {{{","int f() { /* {{{ */","/* comment */","\tdelta"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["int f() { /* {{{ */","plain {{{","","\tdelta","日本語","\tdelta","","/* comment */","日本語","\"quote comment {{{","   * star text","tab\there"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["# hash {{{ open","x }}} close","  // {{{2 marked","plain {{{","ctrl\x01char","\"quote comment {{{","tab\there","tab\there","   * star text","plain {{{","plain {{{","alpha","// line comment","z }}}2","\"quote comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["tab\there","  // {{{2 marked","  /*","\"quote comment {{{","日本語","// line comment","plain {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\\<C-a>x\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["/* comment */","  /*","x }}} close","// line comment","ctrl\x01char","x }}} close","y {{{1 lvl","ctrl\x01char","   * star text","int f() { /* {{{ */","\tdelta"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '\"\\<C-a>x\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["// line comment","\"quote comment {{{","\"quote comment {{{","  /*","\tdelta","   ","/* comment */","# hash {{{ open","plain {{{","/* comment */","# hash {{{ open","y {{{1 lvl","plain {{{","  /*"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"x\\ty\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["# hash {{{ open","# hash {{{ open","日本語","   * star text","# hash {{{ open","# hash {{{ open","tab\there","// line comment"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["/* comment */","# hash {{{ open","# hash {{{ open","   ","  beta gamma","plain {{{","alpha"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "3,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["alpha","  // {{{2 marked","alpha","\tdelta","z }}}2","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'repeat(\"ab\", 3)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["tab\there","# hash {{{ open","int f() { /* {{{ */","x }}} close","plain {{{","\tdelta"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["tab\there","\tdelta","\tdelta","plain {{{","\"quote comment {{{","   ","ctrl\x01char","y {{{1 lvl","# hash {{{ open"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["日本語","plain {{{","y {{{1 lvl","\tdelta","   */","plain {{{","\tdelta","alpha",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   * star text","// line comment","\tdelta","z }}}2","日本語","int f() { /* {{{ */","  // {{{2 marked"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["x }}} close","/* comment */","日本語","\tdelta","int f() { /* {{{ */","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\\<C-a>x\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"x\\ty\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["ctrl\x01char","   */","\"quote comment {{{","\"quote comment {{{","alpha","// line comment","","   */","   */","\tdelta","x }}} close","\tdelta","  beta gamma","/* comment */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "8,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\tdelta","","ctrl\x01char","日本語","   ","plain {{{","   ","  // {{{2 marked","  beta gamma","   * star text","  /*","int f() { /* {{{ */","   */","日本語"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "12,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"x\\ty\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '%s;'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["/* comment */","\"quote comment {{{","   */","   */","# hash {{{ open","\"quote comment {{{","int f() { /* {{{ */","y {{{1 lvl","// line comment","ctrl\x01char","   */","ctrl\x01char","tab\there","z }}}2","","日本語"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   * star text","ctrl\x01char","日本語","/* comment */","/* comment */","x }}} close","   ","  /*","plain {{{","z }}}2",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '%s;'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["# hash {{{ open","日本語","  /*","y {{{1 lvl","alpha","alpha","plain {{{","# hash {{{ open","# hash {{{ open","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["x }}} close","# hash {{{ open","int f() { /* {{{ */","  /*","// line comment","   */","plain {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '\"x\\ty\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'repeat(\"ab\", 3)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\"quote comment {{{","","\"quote comment {{{","ctrl\x01char","  // {{{2 marked","\"quote comment {{{","y {{{1 lvl","\"quote comment {{{","z }}}2","   ","tab\there"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["plain {{{","  beta gamma","   */","","\tdelta","  beta gamma","int f() { /* {{{ */","int f() { /* {{{ */","# hash {{{ open","// line comment","   */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   ","","# hash {{{ open","\"quote comment {{{","alpha","  beta gamma","// line comment","// line comment","  beta gamma","  // {{{2 marked","/* comment */","/* comment */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["tab\there","plain {{{","  // {{{2 marked","","/* comment */","tab\there","\"quote comment {{{","  beta gamma","int f() { /* {{{ */","alpha"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  beta gamma","  beta gamma","tab\there","alpha","   * star text","   */","alpha","// line comment","日本語","/* comment */","\tdelta","ctrl\x01char"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\tdelta","  /*","# hash {{{ open","  /*","  beta gamma","  /*","   ","","y {{{1 lvl","plain {{{","alpha","  beta gamma","# hash {{{ open",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "14,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  beta gamma","\tdelta","alpha","alpha","tab\there","  beta gamma","日本語","tab\there","","ctrl\x01char","alpha","z }}}2","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "13,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["// line comment","   ","  beta gamma","/* comment */","plain {{{","\"quote comment {{{","y {{{1 lvl","z }}}2","   ","ctrl\x01char","int f() { /* {{{ */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["/* comment */","/* comment */","y {{{1 lvl","   * star text","# hash {{{ open","# hash {{{ open","\"quote comment {{{","int f() { /* {{{ */","\tdelta","z }}}2","  beta gamma","   */","plain {{{","   * star text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["// line comment","  /*","/* comment */","   */","  /*","   */","int f() { /* {{{ */","# hash {{{ open","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  // {{{2 marked","","\"quote comment {{{","plain {{{","tab\there","z }}}2","\"quote comment {{{","// line comment","// line comment","# hash {{{ open","  // {{{2 marked","int f() { /* {{{ */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   * star text","tab\there","x }}} close","   * star text","z }}}2","x }}} close","  // {{{2 marked","日本語","alpha","ctrl\x01char","tab\there","x }}} close","","tab\there"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'repeat(\"ab\", 3)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\"quote comment {{{","x }}} close","# hash {{{ open","\"quote comment {{{","ctrl\x01char","alpha","\"quote comment {{{","plain {{{","   ","x }}} close","z }}}2","ctrl\x01char","  // {{{2 marked"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "12,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["","   * star text","z }}}2","int f() { /* {{{ */","/* comment */","tab\there","\tdelta","  // {{{2 marked"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["ctrl\x01char","// line comment","   ","// line comment","plain {{{","日本語"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["/* comment */","   */","ctrl\x01char","ctrl\x01char","  /*","\"quote comment {{{","y {{{1 lvl","  beta gamma","alpha","x }}} close","y {{{1 lvl","y {{{1 lvl","x }}} close","","tab\there","  /*"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["plain {{{","  // {{{2 marked","z }}}2","   * star text","// line comment","  beta gamma","日本語","z }}}2","x }}} close"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\"quote comment {{{","  beta gamma","  beta gamma","   ","\"quote comment {{{","","z }}}2","z }}}2","z }}}2","# hash {{{ open","int f() { /* {{{ */","   ","# hash {{{ open",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  /*","int f() { /* {{{ */","日本語","   ","  // {{{2 marked","plain {{{","   * star text","int f() { /* {{{ */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  /*","  /*","plain {{{","int f() { /* {{{ */","  /*","\"quote comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["y {{{1 lvl","日本語","","","ctrl\x01char","// line comment"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"x\\ty\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["ctrl\x01char","   */","alpha","ctrl\x01char","\tdelta","// line comment"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["# hash {{{ open","ctrl\x01char","","// line comment","   */","ctrl\x01char"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  /*","   ","日本語","// line comment","# hash {{{ open","z }}}2","   ","y {{{1 lvl","/* comment */","   */","y {{{1 lvl","\tdelta","  beta gamma","x }}} close","  // {{{2 marked","日本語"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,16fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  /*","// line comment","# hash {{{ open","alpha","   */","tab\there"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  /*","\"quote comment {{{","  /*","y {{{1 lvl","// line comment","   ","  /*","// line comment","  /*","// line comment"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "2,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["","plain {{{","日本語","   */","tab\there","z }}}2","   ","y {{{1 lvl","  // {{{2 marked","","   * star text","   * star text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["# hash {{{ open","// line comment","  /*","int f() { /* {{{ */","// line comment","y {{{1 lvl","  // {{{2 marked","/* comment */","y {{{1 lvl","日本語","# hash {{{ open"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["alpha","x }}} close","  beta gamma","x }}} close","","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\\<C-a>x\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["","\tdelta","\tdelta","alpha","   * star text","tab\there"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   */","tab\there","// line comment","z }}}2","alpha","日本語","日本語","ctrl\x01char","/* comment */","plain {{{","x }}} close"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\tdelta","\tdelta","# hash {{{ open","\tdelta","alpha","x }}} close","/* comment */","   */","tab\there","# hash {{{ open","","   ","x }}} close","\"quote comment {{{","// line comment"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "6,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'repeat(\"ab\", 3)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["z }}}2","\"quote comment {{{","/* comment */","// line comment","x }}} close","tab\there","\"quote comment {{{","tab\there","\"quote comment {{{","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "4,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  beta gamma","日本語","  /*","# hash {{{ open","  beta gamma","  /*","   * star text","   ","","\tdelta",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["","  beta gamma","日本語","","  // {{{2 marked","# hash {{{ open","","   * star text","plain {{{","  /*","int f() { /* {{{ */","   ","   * star text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["z }}}2","/* comment */","int f() { /* {{{ */","int f() { /* {{{ */","  /*","int f() { /* {{{ */","int f() { /* {{{ */","","// line comment","日本語"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["plain {{{","tab\there","  /*","  // {{{2 marked","日本語","  // {{{2 marked","y {{{1 lvl","// line comment","  beta gamma"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["/* comment */","  /*","# hash {{{ open","\"quote comment {{{","","  /*","plain {{{","alpha","plain {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\"quote comment {{{","plain {{{","  beta gamma","\tdelta","   ","alpha","tab\there","  /*","  beta gamma","日本語","// line comment","// line comment","日本語","int f() { /* {{{ */","/* comment */","alpha"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'repeat(\"ab\", 3)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["y {{{1 lvl","   */","日本語","alpha","ctrl\x01char","// line comment","y {{{1 lvl","tab\there","\tdelta","/* comment */","日本語","alpha","int f() { /* {{{ */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["tab\there","  beta gamma","int f() { /* {{{ */","# hash {{{ open","x }}} close","# hash {{{ open","// line comment","   * star text","# hash {{{ open","  beta gamma","x }}} close"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '%s;'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["alpha","# hash {{{ open","alpha","   ","tab\there","  beta gamma","","   ","// line comment","日本語","# hash {{{ open"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '%s;'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  // {{{2 marked","int f() { /* {{{ */","tab\there","日本語","  // {{{2 marked","/* comment */","   * star text","","alpha","  /*","/* comment */","","  /*","ctrl\x01char"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "1,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  /*","// line comment","// line comment","x }}} close","z }}}2","  // {{{2 marked","   */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  /*","ctrl\x01char","/* comment */","","\tdelta","  // {{{2 marked","y {{{1 lvl","   * star text","y {{{1 lvl","  // {{{2 marked"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "4,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\tdelta","","tab\there","","","日本語","  /*","  // {{{2 marked","alpha","# hash {{{ open","","   ","// line comment","\"quote comment {{{","alpha"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   ","plain {{{","int f() { /* {{{ */","   */","  beta gamma","tab\there","z }}}2","日本語","  /*","/* comment */","/* comment */","ctrl\x01char"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'repeat(\"ab\", 3)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   * star text","int f() { /* {{{ */","x }}} close","z }}}2","  beta gamma","日本語","// line comment","alpha","\tdelta","/* comment */","\tdelta"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "5,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'repeat(\"ab\", 3)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  // {{{2 marked","   */","z }}}2","ctrl\x01char","ctrl\x01char","tab\there","\tdelta","日本語","x }}} close","","x }}} close","# hash {{{ open","ctrl\x01char","   */","   */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["","int f() { /* {{{ */","// line comment","alpha","   */","  beta gamma","\"quote comment {{{","// line comment","  beta gamma","  // {{{2 marked","int f() { /* {{{ */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["x }}} close","\tdelta","  // {{{2 marked","// line comment","   * star text","y {{{1 lvl","// line comment","/* comment */","/* comment */","# hash {{{ open","   */","  /*"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["日本語","z }}}2","","  /*","ctrl\x01char","tab\there","日本語","日本語","   * star text","  beta gamma","y {{{1 lvl","日本語",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "5,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\tdelta","   ","alpha","  /*","/* comment */","plain {{{","\"quote comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'repeat(\"ab\", 3)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["","alpha","  beta gamma","int f() { /* {{{ */","int f() { /* {{{ */","# hash {{{ open","   * star text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["ctrl\x01char","x }}} close","tab\there","plain {{{","# hash {{{ open","   */",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["# hash {{{ open","   * star text","# hash {{{ open","z }}}2","   */","/* comment */","# hash {{{ open","\"quote comment {{{","\"quote comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "1,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   * star text","\tdelta","y {{{1 lvl","   */","y {{{1 lvl","\tdelta","int f() { /* {{{ */","plain {{{","tab\there"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "6,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["tab\there","  // {{{2 marked","ctrl\x01char","plain {{{","   * star text","y {{{1 lvl","/* comment */","z }}}2","x }}} close","ctrl\x01char"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["z }}}2","日本語","  beta gamma","x }}} close","# hash {{{ open","# hash {{{ open","  // {{{2 marked","日本語","// line comment","","plain {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["ctrl\x01char","\tdelta","plain {{{","\"quote comment {{{","","# hash {{{ open","ctrl\x01char","","tab\there","plain {{{","# hash {{{ open","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "10,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'repeat(\"ab\", 3)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["plain {{{","tab\there","\tdelta","// line comment","   ","  // {{{2 marked"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '%s;'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["alpha","   */","tab\there","# hash {{{ open","   */","   */","int f() { /* {{{ */","\tdelta","  beta gamma","tab\there","tab\there","int f() { /* {{{ */","/* comment */","  beta gamma"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\\<C-a>x\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["# hash {{{ open","/* comment */","   ","日本語","x }}} close","  // {{{2 marked","y {{{1 lvl","x }}} close","x }}} close","tab\there","\"quote comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "9,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  beta gamma","   */","\"quote comment {{{","alpha","/* comment */","y {{{1 lvl","// line comment","ctrl\x01char","z }}}2","   */","z }}}2","   */","// line comment","y {{{1 lvl","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'repeat(\"ab\", 3)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["int f() { /* {{{ */","tab\there","alpha","\"quote comment {{{","x }}} close","tab\there","   * star text","  /*","z }}}2","alpha"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["ctrl\x01char","y {{{1 lvl","日本語","   * star text","","alpha","plain {{{","\"quote comment {{{","  // {{{2 marked","x }}} close"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["/* comment */","y {{{1 lvl","// line comment","z }}}2","// line comment","   ","y {{{1 lvl","   * star text","  // {{{2 marked","// line comment","tab\there","   */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '\"x\\ty\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["tab\there","   ","  // {{{2 marked","x }}} close","  /*","   * star text","ctrl\x01char"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   */","  beta gamma","   * star text","plain {{{","y {{{1 lvl","# hash {{{ open","int f() { /* {{{ */","z }}}2","ctrl\x01char","日本語"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["z }}}2","  beta gamma","x }}} close","\"quote comment {{{","int f() { /* {{{ */","\"quote comment {{{","日本語","\"quote comment {{{","tab\there","   ","  /*","int f() { /* {{{ */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  /*","\tdelta","y {{{1 lvl","y {{{1 lvl","/* comment */","   */","日本語","# hash {{{ open","y {{{1 lvl","\"quote comment {{{","\"quote comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '%s;'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   ","  // {{{2 marked","  /*","y {{{1 lvl","日本語","z }}}2","ctrl\x01char"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   ","  // {{{2 marked","  /*","int f() { /* {{{ */","plain {{{","   */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["/* comment */","// line comment","plain {{{","   ","  /*","   */","y {{{1 lvl","   ","  beta gamma","  // {{{2 marked","   ","z }}}2","int f() { /* {{{ */","# hash {{{ open","\"quote comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["plain {{{","   */","x }}} close","tab\there","int f() { /* {{{ */","tab\there","tab\there","x }}} close","tab\there","# hash {{{ open","x }}} close","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["# hash {{{ open","x }}} close","日本語","int f() { /* {{{ */","int f() { /* {{{ */","  // {{{2 marked"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["tab\there","  // {{{2 marked","# hash {{{ open","# hash {{{ open","tab\there","// line comment","日本語","  beta gamma","\"quote comment {{{","# hash {{{ open","   */","// line comment","z }}}2","alpha","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "12,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["ctrl\x01char","  /*","日本語","/* comment */","   * star text","# hash {{{ open","   * star text","  /*","y {{{1 lvl"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\\<C-a>x\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["alpha","alpha","   * star text","/* comment */","\tdelta","","// line comment","tab\there"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "3,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["/* comment */","ctrl\x01char","y {{{1 lvl","alpha","\tdelta","","ctrl\x01char","x }}} close","ctrl\x01char","alpha","日本語","   ","  // {{{2 marked","ctrl\x01char","   * star text","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'repeat(\"ab\", 3)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["// line comment","/* comment */","int f() { /* {{{ */","日本語","  beta gamma","  beta gamma"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '%s;'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"x\\ty\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["// line comment","  beta gamma","alpha","ctrl\x01char","\"quote comment {{{","  /*","  // {{{2 marked","y {{{1 lvl","y {{{1 lvl","   ","   ","\tdelta","","# hash {{{ open"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "9,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["x }}} close","/* comment */","ctrl\x01char","int f() { /* {{{ */","plain {{{","  beta gamma"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["alpha","# hash {{{ open","z }}}2","日本語","   ","// line comment","// line comment","tab\there","x }}} close","","\"quote comment {{{","   */","# hash {{{ open"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "8,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["/* comment */","ctrl\x01char","// line comment","int f() { /* {{{ */","plain {{{","alpha","x }}} close",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["y {{{1 lvl","alpha","// line comment","/* comment */","plain {{{","  /*"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["日本語","  beta gamma","\"quote comment {{{","z }}}2","  /*","# hash {{{ open","  /*","# hash {{{ open","日本語","tab\there"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  /*","alpha","  /*","\tdelta","  /*","y {{{1 lvl","\tdelta","  // {{{2 marked","x }}} close","  /*","plain {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["/* comment */","   */","# hash {{{ open","/* comment */","/* comment */","y {{{1 lvl","","alpha"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["plain {{{","  beta gamma","y {{{1 lvl","   ","\tdelta","// line comment","x }}} close","tab\there","  // {{{2 marked","/* comment */","   * star text","/* comment */","\tdelta","  // {{{2 marked","tab\there"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "15,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\"quote comment {{{","/* comment */","  beta gamma","\tdelta","  // {{{2 marked","日本語","y {{{1 lvl","   */","plain {{{","  beta gamma","  /*","/* comment */","int f() { /* {{{ */","\"quote comment {{{","alpha"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  beta gamma","   */","# hash {{{ open","/* comment */","   */","\"quote comment {{{","# hash {{{ open"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  /*","/* comment */","  // {{{2 marked","   */","   */","\"quote comment {{{","// line comment"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'repeat(\"ab\", 3)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"x\\ty\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["ctrl\x01char","plain {{{","","x }}} close","   */","","日本語"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "3,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\tdelta","ctrl\x01char","","   * star text","\tdelta","tab\there","tab\there","\"quote comment {{{","tab\there"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "8,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   * star text","# hash {{{ open","ctrl\x01char","  /*","x }}} close","y {{{1 lvl","// line comment","   */","tab\there","","   * star text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "8,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["ctrl\x01char","   * star text","\tdelta","alpha","alpha","  beta gamma","   * star text","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\\<C-a>x\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  // {{{2 marked","日本語","\"quote comment {{{","plain {{{","  // {{{2 marked","y {{{1 lvl","ctrl\x01char","\"quote comment {{{","ctrl\x01char","plain {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "8,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  beta gamma","# hash {{{ open","   ","z }}}2","日本語","  // {{{2 marked","alpha","  /*","   * star text","\"quote comment {{{","  beta gamma","   * star text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '%s;'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["日本語","  beta gamma","int f() { /* {{{ */","/* comment */","\tdelta","  // {{{2 marked","/* comment */","y {{{1 lvl","z }}}2","// line comment","   * star text","x }}} close","   ","\"quote comment {{{","// line comment"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "3,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'repeat(\"ab\", 3)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  // {{{2 marked","  // {{{2 marked","日本語","\tdelta","  beta gamma","","z }}}2","  // {{{2 marked","","alpha","y {{{1 lvl",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["int f() { /* {{{ */","\tdelta","/* comment */","# hash {{{ open","alpha","// line comment","ctrl\x01char","日本語","ctrl\x01char","\"quote comment {{{","  /*"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'repeat(\"ab\", 3)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  beta gamma","tab\there","tab\there","int f() { /* {{{ */","y {{{1 lvl","\tdelta","int f() { /* {{{ */","plain {{{","z }}}2","int f() { /* {{{ */","  /*","  // {{{2 marked","y {{{1 lvl","x }}} close","  // {{{2 marked"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '\"\\<C-a>x\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["// line comment","tab\there","\tdelta","   * star text","\"quote comment {{{","   ","  // {{{2 marked"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '%s;'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '%s;'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   ","   ","x }}} close","  beta gamma","   ","  /*","plain {{{","   ","ctrl\x01char","int f() { /* {{{ */","  // {{{2 marked","  // {{{2 marked"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'repeat(\"ab\", 3)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["ctrl\x01char","/* comment */","  // {{{2 marked","ctrl\x01char","  beta gamma","\tdelta","   * star text","日本語","   * star text","   * star text","  beta gamma","# hash {{{ open","// line comment","ctrl\x01char"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"x\\ty\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   ","  // {{{2 marked","z }}}2","// line comment","   * star text","  beta gamma","   * star text","alpha","x }}} close","   ","# hash {{{ open","y {{{1 lvl","   */","日本語","// line comment"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '\"\\<C-a>x\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["alpha","int f() { /* {{{ */","\tdelta","   * star text","alpha","日本語","int f() { /* {{{ */","日本語","   */","# hash {{{ open"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["ctrl\x01char","ctrl\x01char","   * star text","plain {{{","\"quote comment {{{","int f() { /* {{{ */","\"quote comment {{{","  /*","\"quote comment {{{","日本語","   ","x }}} close"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\\<C-a>x\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["","ctrl\x01char","plain {{{","","  beta gamma","y {{{1 lvl","x }}} close"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '%s;'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   ","   */","# hash {{{ open","// line comment","   * star text","\"quote comment {{{","/* comment */","   * star text","/* comment */","  /*","日本語","  /*","  beta gamma",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "8,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"x\\ty\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["tab\there","x }}} close","int f() { /* {{{ */","   ","y {{{1 lvl","\tdelta","ctrl\x01char","int f() { /* {{{ */","/* comment */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["// line comment","ctrl\x01char","  beta gamma","   ","ctrl\x01char","  beta gamma","   * star text","plain {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["日本語","x }}} close","ctrl\x01char","y {{{1 lvl","alpha","y {{{1 lvl","x }}} close","plain {{{","   */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["// line comment","","tab\there","plain {{{","\"quote comment {{{","int f() { /* {{{ */","  beta gamma","tab\there","# hash {{{ open"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   ","ctrl\x01char","alpha","   * star text","# hash {{{ open","plain {{{","\"quote comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["int f() { /* {{{ */","int f() { /* {{{ */","x }}} close","x }}} close","y {{{1 lvl","/* comment */","# hash {{{ open","z }}}2","z }}}2","// line comment","   * star text","y {{{1 lvl"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  // {{{2 marked","   ","  beta gamma","","int f() { /* {{{ */","alpha","y {{{1 lvl","# hash {{{ open","  beta gamma","y {{{1 lvl","// line comment","/* comment */","alpha","  // {{{2 marked"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["x }}} close","x }}} close","日本語","   ","tab\there","","// line comment","日本語","  beta gamma","   * star text","  beta gamma","\"quote comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  /*","  // {{{2 marked","# hash {{{ open","  beta gamma","\"quote comment {{{","ctrl\x01char","# hash {{{ open","   */","  /*","\tdelta","/* comment */","// line comment","int f() { /* {{{ */","ctrl\x01char",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   * star text","ctrl\x01char","int f() { /* {{{ */","z }}}2","// line comment","   * star text","// line comment","# hash {{{ open","y {{{1 lvl","tab\there","// line comment","ctrl\x01char"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["# hash {{{ open","\"quote comment {{{","  // {{{2 marked","\"quote comment {{{","alpha","y {{{1 lvl","  // {{{2 marked","\tdelta","int f() { /* {{{ */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   * star text","\tdelta","/* comment */","   * star text","# hash {{{ open","alpha","  /*"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  // {{{2 marked","plain {{{","   ","y {{{1 lvl","   ","  /*"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '%s;'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  /*","z }}}2","# hash {{{ open","ctrl\x01char","z }}}2","  // {{{2 marked"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'foldtext()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["ctrl\x01char","/* comment */","   */","// line comment","plain {{{","ctrl\x01char","int f() { /* {{{ */","   */","  // {{{2 marked","日本語","tab\there"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"x\\ty\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   ","/* comment */","ctrl\x01char","\tdelta","z }}}2","z }}}2","\tdelta"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["日本語","\"quote comment {{{","ctrl\x01char","\"quote comment {{{","日本語","y {{{1 lvl","z }}}2","x }}} close","x }}} close","ctrl\x01char","日本語","","日本語"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["/* comment */","plain {{{","","ctrl\x01char","   ","  beta gamma","z }}}2","日本語","   * star text","int f() { /* {{{ */","y {{{1 lvl","y {{{1 lvl","# hash {{{ open","ctrl\x01char","plain {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["alpha","plain {{{","ctrl\x01char","  beta gamma","\"quote comment {{{","   */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["y {{{1 lvl","tab\there","// line comment","plain {{{","plain {{{","x }}} close","# hash {{{ open","// line comment"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\tdelta","ctrl\x01char","  beta gamma","   ","z }}}2","z }}}2","y {{{1 lvl","tab\there","# hash {{{ open","\tdelta","   */","  /*","# hash {{{ open","  // {{{2 marked","int f() { /* {{{ */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["int f() { /* {{{ */","tab\there","x }}} close","日本語","   * star text","tab\there","int f() { /* {{{ */","\"quote comment {{{","  beta gamma"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["// line comment","plain {{{","z }}}2","  // {{{2 marked","  /*","# hash {{{ open","  beta gamma","plain {{{","# hash {{{ open","ctrl\x01char","tab\there","   */","","z }}}2","/* comment */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "8,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["z }}}2","日本語","  /*","日本語","// line comment","tab\there","   * star text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["ctrl\x01char","   ","日本語","  /*","/* comment */","   * star text","\"quote comment {{{","ctrl\x01char","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["# hash {{{ open","   * star text","  // {{{2 marked","\tdelta","tab\there","x }}} close"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["# hash {{{ open","alpha","","\tdelta","/* comment */","   ","alpha","   */","\"quote comment {{{","  // {{{2 marked","z }}}2","x }}} close","  beta gamma","int f() { /* {{{ */","plain {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["日本語","tab\there","日本語","/* comment */","plain {{{","alpha","   */","日本語","// line comment","tab\there","ctrl\x01char","y {{{1 lvl"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["tab\there","tab\there","  // {{{2 marked","   * star text","z }}}2","\"quote comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '\"x\\ty\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["ctrl\x01char","   */","alpha","tab\there","  // {{{2 marked","x }}} close","int f() { /* {{{ */","int f() { /* {{{ */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '\"x\\ty\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["plain {{{","# hash {{{ open","","// line comment","x }}} close","  beta gamma","int f() { /* {{{ */","# hash {{{ open","  // {{{2 marked","ctrl\x01char","tab\there","\tdelta","日本語","   ","x }}} close","   */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '%s;'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["ctrl\x01char","  // {{{2 marked","  // {{{2 marked","/* comment */","x }}} close","   ","日本語","int f() { /* {{{ */","\tdelta","   * star text","  /*","x }}} close","  beta gamma","   */","int f() { /* {{{ */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   */","z }}}2","tab\there","  // {{{2 marked","z }}}2","  /*"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  beta gamma","ctrl\x01char","tab\there","   ","日本語","y {{{1 lvl","/* comment */","# hash {{{ open","日本語","   ","tab\there","","  // {{{2 marked",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '%s;'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["int f() { /* {{{ */","  /*","alpha","/* comment */","   */","  beta gamma","  /*","  beta gamma","   * star text","// line comment"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "2,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'repeat(\"ab\", 3)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["/* comment */","   * star text","   ","  beta gamma","// line comment",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["int f() { /* {{{ */","/* comment */","z }}}2","alpha","  /*","","alpha","x }}} close","# hash {{{ open","# hash {{{ open","ctrl\x01char","   * star text","alpha"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["plain {{{","   * star text","// line comment","\"quote comment {{{","日本語","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'repeat(\"ab\", 3)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\"quote comment {{{","x }}} close","tab\there","int f() { /* {{{ */","// line comment","x }}} close","# hash {{{ open","# hash {{{ open","tab\there","tab\there","y {{{1 lvl","z }}}2","   ","# hash {{{ open","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\tdelta","plain {{{","   * star text","日本語","plain {{{","\tdelta"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  beta gamma","tab\there","alpha","plain {{{","ctrl\x01char","/* comment */","  /*","  beta gamma","z }}}2","alpha","   * star text","  beta gamma","  /*","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["// line comment","   ","ctrl\x01char","ctrl\x01char","   */","\"quote comment {{{","  // {{{2 marked","   */","\"quote comment {{{","  beta gamma","plain {{{","tab\there","   */","ctrl\x01char"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  // {{{2 marked","  // {{{2 marked","   * star text","  beta gamma","   * star text","y {{{1 lvl","/* comment */","  /*","   */","plain {{{","日本語"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "3,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"x\\ty\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\tdelta","# hash {{{ open","x }}} close","   * star text","x }}} close","int f() { /* {{{ */","alpha","   * star text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'repeat(\"ab\", 3)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["# hash {{{ open","tab\there","# hash {{{ open","alpha","x }}} close","y {{{1 lvl","alpha","","plain {{{","ctrl\x01char","  /*","tab\there","alpha","  /*","ctrl\x01char"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '\"\\<C-a>x\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  beta gamma","tab\there","z }}}2","","// line comment","  // {{{2 marked","alpha","  /*","plain {{{","/* comment */","   */","/* comment */","\tdelta","plain {{{","ctrl\x01char","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "14,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["ctrl\x01char","","alpha","   */","x }}} close","y {{{1 lvl","   * star text","x }}} close"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["plain {{{","","   * star text","\tdelta","// line comment","  // {{{2 marked","  /*","# hash {{{ open"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["alpha","   */","ctrl\x01char","日本語","  /*","  beta gamma","   * star text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '\"\\<C-a>x\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["","","// line comment","// line comment","   * star text","   ","z }}}2","int f() { /* {{{ */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["日本語","  beta gamma","  /*","plain {{{","\"quote comment {{{","z }}}2","  /*"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   */","tab\there","   ","   */","z }}}2","   ","\"quote comment {{{","日本語","  // {{{2 marked","# hash {{{ open","   * star text","\tdelta","  beta gamma","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["plain {{{","ctrl\x01char","ctrl\x01char","\"quote comment {{{","tab\there","tab\there","   * star text","tab\there","/* comment */","  // {{{2 marked","int f() { /* {{{ */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  beta gamma","   */","tab\there","x }}} close","# hash {{{ open","/* comment */","   */","/* comment */","  beta gamma","plain {{{","# hash {{{ open","alpha","alpha"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "6,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["# hash {{{ open","   ","  // {{{2 marked","# hash {{{ open","日本語","/* comment */","// line comment","z }}}2","# hash {{{ open","   */","  beta gamma","plain {{{","z }}}2","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '%s;'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["x }}} close","alpha","tab\there","z }}}2","// line comment","  /*","int f() { /* {{{ */","x }}} close","\tdelta","y {{{1 lvl","ctrl\x01char","z }}}2","y {{{1 lvl","   */","\tdelta"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\tdelta","  beta gamma","   */","   * star text","   * star text","日本語","  beta gamma","plain {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   * star text","/* comment */","// line comment","/* comment */","// line comment","tab\there","   * star text","ctrl\x01char","ctrl\x01char"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["plain {{{","ctrl\x01char","   ","# hash {{{ open","/* comment */","y {{{1 lvl","\tdelta","x }}} close"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '%s;'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["y {{{1 lvl","int f() { /* {{{ */","alpha","# hash {{{ open","ctrl\x01char","x }}} close","   ","tab\there","/* comment */","\tdelta","int f() { /* {{{ */","int f() { /* {{{ */","","ctrl\x01char",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'repeat(\"ab\", 3)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["tab\there","// line comment","// line comment","\tdelta","y {{{1 lvl","\tdelta","   * star text","x }}} close","tab\there","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["y {{{1 lvl","/* comment */","\tdelta","# hash {{{ open","日本語","   ","// line comment","y {{{1 lvl","plain {{{","   */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\\<C-a>x\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   * star text","// line comment","\"quote comment {{{","   * star text","  /*","\"quote comment {{{","   */","y {{{1 lvl","int f() { /* {{{ */","   */","// line comment"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  /*","/* comment */","alpha","x }}} close","   * star text","y {{{1 lvl","  // {{{2 marked","\"quote comment {{{","  // {{{2 marked","  beta gamma","日本語","y {{{1 lvl","int f() { /* {{{ */","   "])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "14,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "14,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["y {{{1 lvl","   */","日本語","# hash {{{ open","\"quote comment {{{","\"quote comment {{{","\tdelta","  beta gamma","  /*","ctrl\x01char"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["plain {{{","   ","日本語","// line comment","x }}} close","  // {{{2 marked","   ","\"quote comment {{{","日本語","  /*","/* comment */","   ","   * star text",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "13,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "11,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'repeat(\"ab\", 3)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["// line comment","plain {{{","int f() { /* {{{ */","/* comment */","   ","int f() { /* {{{ */","z }}}2","日本語","tab\there",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'v:foldlevel'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '%s;'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["# hash {{{ open","alpha","   * star text","/* comment */","tab\there","tab\there","z }}}2","   * star text","\tdelta","// line comment","   * star text","plain {{{","\"quote comment {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "6,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '%s;'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["ctrl\x01char","   */","  // {{{2 marked","alpha","  // {{{2 marked","alpha","   */","y {{{1 lvl","y {{{1 lvl","  beta gamma"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["// line comment","   */","// line comment","","   */","/* comment */","\tdelta"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["ctrl\x01char","\"quote comment {{{","x }}} close","ctrl\x01char","\"quote comment {{{","# hash {{{ open","y {{{1 lvl","y {{{1 lvl","# hash {{{ open"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  beta gamma","\"quote comment {{{","   */","   */","ctrl\x01char","alpha","ctrl\x01char","x }}} close","# hash {{{ open","  // {{{2 marked","/* comment */",""])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "12,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "9,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\tdelta","\tdelta","   */","  // {{{2 marked","ctrl\x01char","plain {{{","ctrl\x01char","y {{{1 lvl","alpha","   * star text","   ","tab\there"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["int f() { /* {{{ */","   */","ctrl\x01char","x }}} close","  /*","/* comment */","tab\there","ctrl\x01char","x }}} close"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["alpha","y {{{1 lvl","// line comment","x }}} close","# hash {{{ open","\tdelta","  beta gamma","z }}}2","int f() { /* {{{ */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "4,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["plain {{{","   */","","  beta gamma","   * star text","x }}} close","/* comment */","  beta gamma","// line comment","z }}}2","y {{{1 lvl","  // {{{2 marked","y {{{1 lvl","   ","\"quote comment {{{","z }}}2"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '# %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "8,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["","日本語","ctrl\x01char","// line comment","ctrl\x01char","x }}} close","# hash {{{ open","x }}} close","tab\there","   ","   */","/* comment */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   * star text","\tdelta","int f() { /* {{{ */","tab\there","日本語","alpha","y {{{1 lvl","  // {{{2 marked","/* comment */","y {{{1 lvl","\"quote comment {{{","# hash {{{ open","// line comment","  /*"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "13,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,13fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'v:folddashes . v:foldstart . \":\" . v:foldend'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   */","y {{{1 lvl","","z }}}2","plain {{{","alpha","","\"quote comment {{{","  beta gamma","\tdelta","  beta gamma","tab\there"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "12,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["// line comment","","  beta gamma","x }}} close","\tdelta","  // {{{2 marked"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["# hash {{{ open","int f() { /* {{{ */","   * star text","tab\there","\"quote comment {{{","ctrl\x01char","\"quote comment {{{","// line comment","x }}} close","int f() { /* {{{ */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '\"x\\ty\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"x\\ty\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["x }}} close","   * star text","  /*","plain {{{","ctrl\x01char","  // {{{2 marked","   ","   * star text"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '\"x\\ty\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["ctrl\x01char","   */","x }}} close","ctrl\x01char","   ","  // {{{2 marked","\"quote comment {{{","z }}}2","   ","  /*","plain {{{","\"quote comment {{{","x }}} close","日本語"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "11,11fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["","\"quote comment {{{","z }}}2","\"quote comment {{{","y {{{1 lvl","# hash {{{ open","  /*"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["z }}}2","// line comment","   * star text","tab\there","tab\there","/* comment */","   */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=<<,>>" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,1fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["z }}}2","y {{{1 lvl","y {{{1 lvl","  beta gamma","\tdelta","  // {{{2 marked","plain {{{","  // {{{2 marked","plain {{{"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &cms = '%s;'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,2fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["   * star text","alpha","  /*","","\tdelta","\"quote comment {{{","/* comment */","plain {{{","\tdelta","","y {{{1 lvl","z }}}2","plain {{{","  // {{{2 marked"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "14,14fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '<!-- %s -->'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["\tdelta","ctrl\x01char","tab\there","日本語","   * star text","ctrl\x01char","   ","   */","   */","ctrl\x01char"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "10,10fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  beta gamma","\"quote comment {{{","   ","alpha","\tdelta","   * star text","日本語","z }}}2","alpha","alpha","\tdelta"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'getline(v:foldstart)'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "4,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["// line comment","z }}}2","z }}}2","// line comment","// line comment","\tdelta","  // {{{2 marked","plain {{{","/* comment */"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "6,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr=[[,]]" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["tab\there","tab\there","  // {{{2 marked","  /*","y {{{1 lvl","// line comment"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "2,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["  beta gamma","plain {{{","  /*","int f() { /* {{{ */","# hash {{{ open","x }}} close","// line comment","  /*","tab\there"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "1,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "5,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "3,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'foldtext() . \"!\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["y {{{1 lvl","  /*","  // {{{2 marked","\tdelta","","ctrl\x01char","/* comment */","  beta gamma","alpha","z }}}2","// line comment","tab\there","","ctrl\x01char"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = '1+'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,6fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\\<C-a>x\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\\<C-a>x\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '// %s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["// line comment","  /*","y {{{1 lvl","  /*","\"quote comment {{{","// line comment","x }}} close","  // {{{2 marked","   ","alpha","","\tdelta"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "let &fdt = 'string([[\"a\",\"b\"],[\"c\"]])'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = ''" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '/* %s */'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "1,3fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,8fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["/* comment */","/* comment */","   * star text","   ","   ","\tdelta","tab\there"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "2,5fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "7,7fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["/* comment */","int f() { /* {{{ */","// line comment","\"quote comment {{{","alpha","tab\there","plain {{{","// line comment","日本語","// line comment","   * star text","tab\there","   */","int f() { /* {{{ */","\tdelta"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "4,4fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = '\"\"'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "15,15fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["","// line comment","   * star text","  // {{{2 marked","日本語","ctrl\x01char","tab\there","","日本語","   */","  /*","日本語","z }}}2","日本語","alpha","\tdelta"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zM" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "6,9fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "set fmr={{{,}}}" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &fdt = 'nofunc()'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
"---
set ts=8 sw=8 noet so=0 nonumber
call setline(1, ["日本語","# hash {{{ open","# hash {{{ open","/* comment */","int f() { /* {{{ */","\tdelta","ctrl\x01char","   */","# hash {{{ open","y {{{1 lvl","  beta gamma","// line comment","y {{{1 lvl","ctrl\x01char","ctrl\x01char","# hash {{{ open"])
let g:r = []
function! S() abort
  return line(".") . "/" . col(".") . " " . string(map(range(1, line("$")), "foldclosed(v:val)")) . string(map(range(1, line("$")), "foldtextresult(v:val)"))
endfunction
normal! gg
try | execute "11,12fold" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = 'x%sx'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "let &cms = '\"%s'" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
try | execute "normal! zR" | catch | call add(g:r, v:exception) | endtry | call add(g:r, S())
echo join(g:r, "\n")
