autocmd User Foo echo 'foo'
autocmd User Foo,Bar echo 'foobar'
autocmd User Foo
autocmd User
doautocmd User Foo
doautocmd User Bar
doautocmd User Baz
doautocmd User
autocmd! User Foo
autocmd User
doautocmd User Foo
autocmd! User
autocmd User
"---
autocmd User A echo 'a' | echo 'b'
doautocmd User A
autocmd User A echo "c" " not a comment
doautocmd User A
autocmd User | echo 'next'
autocmd User B | echo 'pattern'
"---
autocmd Nope x echo 1
autocmd *x
autocmd * Foo echo 1
autocmd User,Nope x echo 1
doautocmd *
doautocmd Nope
doautocmd User,Nope
augroup G
augroup END
autocmd G Nope x echo 1
autocmd User ++once ++once echo 1
autocmd User nested ++nested echo 1
autocmd User ++nested nested nested echo 1
autocmd User
"---
augroup
augroup G1
autocmd User X echo 'g1'
augroup G2
autocmd User X echo 'g2'
augroup END
autocmd User X echo 'default'
autocmd User X
augroup
autocmd G1 User
doautocmd G2 User X
doautocmd User X
autocmd! G1
autocmd User X
augroup! G2
augroup
autocmd User X
doautocmd User X
augroup G2
augroup
autocmd User X
augroup! G1
augroup! Nope
augroup G3
augroup! G3
augroup END
augroup!
augroup
"---
autocmd User X ++once echo 'once'
autocmd User X echo 'always'
doautocmd User X
doautocmd User X
autocmd User X
"---
autocmd User X echo expand('<amatch>') expand('<afile>') expand('<abuf>')
doautocmd User X
autocmd User * echo 'star' expand('<amatch>')
doautocmd User anything
echo expand('<amatch>')
echo expand('<afile>')
echo expand('<abuf>')
"---
autocmd User X echo 'one' | call Nosuch()
autocmd User X echo 'two'
doautocmd User X
function F()
  doautocmd User X
endfunction
call F()
"---
autocmd User R doautocmd User R
doautocmd User R
"---
autocmd User N echo 'n1' | doautocmd User M
autocmd User M echo 'm'
doautocmd User N
"---
echo exists('##User') exists('##Nope') exists('##bufread') exists('##User,x')
echo exists('#User') exists('#User#X')
autocmd User X echo 1
echo exists('#User') exists('#User#X') exists('#User#Y')
augroup G
autocmd User Y echo 2
augroup END
echo exists('#G') exists('#G#User') exists('#G#User#Y') exists('#G#User#X') exists('#Nope')
echo exists('#nvim.terminal') exists('#G#BufEnter')
autocmd User <buffer> echo 3
echo exists('#User#<buffer>') exists('#User#<buffer=1>')
"---
autocmd User <buffer> echo 'buf'
autocmd User <buffer=1> echo 'buf1'
autocmd User <buffer=99> echo 'buf99'
autocmd User
doautocmd User x
autocmd User <buffer>
autocmd! User <buffer>
autocmd User
"---
autocmd User X echo 'x'
set eventignore=User
doautocmd User X
set eventignore=all,-User
doautocmd User X
set eventignore=all
doautocmd User X
set eventignore=
noautocmd doautocmd User X
echo &eventignore
noautocmd echo &eventignore
set eventignore=Nope
set eventignore=User,
echo &eventignore
set eventignorewin=User
set eventignorewin=BufEnter,WinEnter
echo &eventignorewin
set eventignorewin=all
set eventignorewin=
"---
let s:v = 'script'
autocmd User S echo s:v
doautocmd User S
function G()
  let x = 'local'
  autocmd User L echo exists('x')
  doautocmd User L
endfunction
call G()
"---
autocmd User P let g:p = get(g:, 'p', 0) + 1
autocmd User P,Q echo g:p
doautocmd User P
doautocmd User Q
doautocmd User P,Q
"---
autocmd User *.c echo 'c'
autocmd User *.{c,h} echo 'ch'
autocmd User a?c echo 'q'
autocmd User x/*.c echo 'dir'
doautocmd User foo.c
doautocmd User abc
doautocmd User x/y.c
doautocmd User foo.h
autocmd User {a echo 1
autocmd User a} echo 1
autocmd User
"---
autocmd User X echo 'x'
autocmd User Y echo 'y'
verbose autocmd User
"---
autocmd User LongPatternName echo 'long'
autocmd User 1234567890 echo 'ten'
autocmd User 123456789 echo 'nine'
autocmd User
"---
autocmd User X echo expand('<sfile>')
doautocmd User X
autocmd User Y throw 'oops'
try
  doautocmd User Y
catch
  echo v:exception
endtry
"---
doautocmd <nomodeline> User X
autocmd User X echo 'x'
doautocmd <nomodeline> User X
doautoall User X
doautoall <nomodeline> User X
