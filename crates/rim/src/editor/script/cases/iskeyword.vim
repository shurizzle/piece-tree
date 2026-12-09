
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---

let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=-
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,48-57,_,192-255,.
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
setlocal isk=a-z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@,^_
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk+=32
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=@-@,45
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['foo-bar baz_qux.x']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['a.b-c é-ü 日本-語']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! e"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! b"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ge"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! cwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yiw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! yaw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! daw"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! 3w"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! ciwX\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg0
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg04l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
set isk=^a-z,A-Z
let g:T = ['x@y 1.2e-3 foo_bar-baz']
0put =g:T
$delete _
normal! gg09l
silent execute "normal! A\<C-W>\<C-W>\<Esc>"
echo string(getline(1,'$')) line('.') col('.') string(getreg('"'))
"---
let g:r = []
try | set isk=@,48-57,_,192-255 | catch | call add(g:r, v:exception) | endtry
echo &isk &l:isk &g:isk string(g:r) type(&isk)
"---
silent! setlocal isk=@,48-57,_,192-255
echo &isk &l:isk &g:isk
"---
silent! setglobal isk=@,48-57,_,192-255
echo &isk &l:isk &g:isk
"---
let g:r = []
try | set isk= | catch | call add(g:r, v:exception) | endtry
echo &isk &l:isk &g:isk string(g:r) type(&isk)
"---
silent! setlocal isk=
echo &isk &l:isk &g:isk
"---
silent! setglobal isk=
echo &isk &l:isk &g:isk
"---
let g:r = []
try | set isk=- | catch | call add(g:r, v:exception) | endtry
echo &isk &l:isk &g:isk string(g:r) type(&isk)
"---
silent! setlocal isk=-
echo &isk &l:isk &g:isk
"---
silent! setglobal isk=-
echo &isk &l:isk &g:isk
"---
let g:r = []
try | set isk=a-z | catch | call add(g:r, v:exception) | endtry
echo &isk &l:isk &g:isk string(g:r) type(&isk)
"---
silent! setlocal isk=a-z
echo &isk &l:isk &g:isk
"---
silent! setglobal isk=a-z
echo &isk &l:isk &g:isk
"---
let g:r = []
try | set isk=300 | catch | call add(g:r, v:exception) | endtry
echo &isk &l:isk &g:isk string(g:r) type(&isk)
"---
silent! setlocal isk=300
echo &isk &l:isk &g:isk
"---
silent! setglobal isk=300
echo &isk &l:isk &g:isk
"---
let g:r = []
try | set isk=a- | catch | call add(g:r, v:exception) | endtry
echo &isk &l:isk &g:isk string(g:r) type(&isk)
"---
silent! setlocal isk=a-
echo &isk &l:isk &g:isk
"---
silent! setglobal isk=a-
echo &isk &l:isk &g:isk
"---
let g:r = []
try | set isk=9-1 | catch | call add(g:r, v:exception) | endtry
echo &isk &l:isk &g:isk string(g:r) type(&isk)
"---
silent! setlocal isk=9-1
echo &isk &l:isk &g:isk
"---
silent! setglobal isk=9-1
echo &isk &l:isk &g:isk
"---
let g:r = []
try | set isk=, | catch | call add(g:r, v:exception) | endtry
echo &isk &l:isk &g:isk string(g:r) type(&isk)
"---
silent! setlocal isk=,
echo &isk &l:isk &g:isk
"---
silent! setglobal isk=,
echo &isk &l:isk &g:isk
"---
let g:r = []
try | set isk=a, | catch | call add(g:r, v:exception) | endtry
echo &isk &l:isk &g:isk string(g:r) type(&isk)
"---
silent! setlocal isk=a,
echo &isk &l:isk &g:isk
"---
silent! setglobal isk=a,
echo &isk &l:isk &g:isk
"---
let g:r = []
try | set isk=0 | catch | call add(g:r, v:exception) | endtry
echo &isk &l:isk &g:isk string(g:r) type(&isk)
"---
silent! setlocal isk=0
echo &isk &l:isk &g:isk
"---
silent! setglobal isk=0
echo &isk &l:isk &g:isk
"---
let g:r = []
try | set isk=256 | catch | call add(g:r, v:exception) | endtry
echo &isk &l:isk &g:isk string(g:r) type(&isk)
"---
silent! setlocal isk=256
echo &isk &l:isk &g:isk
"---
silent! setglobal isk=256
echo &isk &l:isk &g:isk
"---
let g:r = []
try | set isk=a\ b | catch | call add(g:r, v:exception) | endtry
echo &isk &l:isk &g:isk string(g:r) type(&isk)
"---
silent! setlocal isk=a\ b
echo &isk &l:isk &g:isk
"---
silent! setglobal isk=a\ b
echo &isk &l:isk &g:isk
"---
let g:r = []
try | set isk=@,^a | catch | call add(g:r, v:exception) | endtry
echo &isk &l:isk &g:isk string(g:r) type(&isk)
"---
silent! setlocal isk=@,^a
echo &isk &l:isk &g:isk
"---
silent! setglobal isk=@,^a
echo &isk &l:isk &g:isk
"---
let g:r = []
try | set isk=^ | catch | call add(g:r, v:exception) | endtry
echo &isk &l:isk &g:isk string(g:r) type(&isk)
"---
silent! setlocal isk=^
echo &isk &l:isk &g:isk
"---
silent! setglobal isk=^
echo &isk &l:isk &g:isk
"---
let g:r = []
try | set isk=^, | catch | call add(g:r, v:exception) | endtry
echo &isk &l:isk &g:isk string(g:r) type(&isk)
"---
silent! setlocal isk=^,
echo &isk &l:isk &g:isk
"---
silent! setglobal isk=^,
echo &isk &l:isk &g:isk
"---
let g:r = []
try | set isk=@-@ | catch | call add(g:r, v:exception) | endtry
echo &isk &l:isk &g:isk string(g:r) type(&isk)
"---
silent! setlocal isk=@-@
echo &isk &l:isk &g:isk
"---
silent! setglobal isk=@-@
echo &isk &l:isk &g:isk
"---
let g:r = []
try | set isk=48-57, | catch | call add(g:r, v:exception) | endtry
echo &isk &l:isk &g:isk string(g:r) type(&isk)
"---
silent! setlocal isk=48-57,
echo &isk &l:isk &g:isk
"---
silent! setglobal isk=48-57,
echo &isk &l:isk &g:isk
"---
let g:r = []
try | set isk=95 | catch | call add(g:r, v:exception) | endtry
echo &isk &l:isk &g:isk string(g:r) type(&isk)
"---
silent! setlocal isk=95
echo &isk &l:isk &g:isk
"---
silent! setglobal isk=95
echo &isk &l:isk &g:isk
"---
let g:r = []
try | set isk=65-90,, | catch | call add(g:r, v:exception) | endtry
echo &isk &l:isk &g:isk string(g:r) type(&isk)
"---
silent! setlocal isk=65-90,,
echo &isk &l:isk &g:isk
"---
silent! setglobal isk=65-90,,
echo &isk &l:isk &g:isk
"---
let g:r = []
try | set isk=@@ | catch | call add(g:r, v:exception) | endtry
echo &isk &l:isk &g:isk string(g:r) type(&isk)
"---
silent! setlocal isk=@@
echo &isk &l:isk &g:isk
"---
silent! setglobal isk=@@
echo &isk &l:isk &g:isk
"---
let g:r = []
try | set isk=1,2,3 | catch | call add(g:r, v:exception) | endtry
echo &isk &l:isk &g:isk string(g:r) type(&isk)
"---
silent! setlocal isk=1,2,3
echo &isk &l:isk &g:isk
"---
silent! setglobal isk=1,2,3
echo &isk &l:isk &g:isk
"---
let g:r = []
try | set isk=^95 | catch | call add(g:r, v:exception) | endtry
echo &isk &l:isk &g:isk string(g:r) type(&isk)
"---
silent! setlocal isk=^95
echo &isk &l:isk &g:isk
"---
silent! setglobal isk=^95
echo &isk &l:isk &g:isk
"---
let g:r = []
try | set isk=é | catch | call add(g:r, v:exception) | endtry
echo &isk &l:isk &g:isk string(g:r) type(&isk)
"---
silent! setlocal isk=é
echo &isk &l:isk &g:isk
"---
silent! setglobal isk=é
echo &isk &l:isk &g:isk
"---
let g:r = []
try | set isk=@,- | catch | call add(g:r, v:exception) | endtry
echo &isk &l:isk &g:isk string(g:r) type(&isk)
"---
silent! setlocal isk=@,-
echo &isk &l:isk &g:isk
"---
silent! setglobal isk=@,-
echo &isk &l:isk &g:isk
"---
let g:r = []
try | set isk=@,@-@ | catch | call add(g:r, v:exception) | endtry
echo &isk &l:isk &g:isk string(g:r) type(&isk)
"---
silent! setlocal isk=@,@-@
echo &isk &l:isk &g:isk
"---
silent! setglobal isk=@,@-@
echo &isk &l:isk &g:isk
"---
set isk+=-
echo &isk &l:isk &g:isk
"---
set isk+=-
setlocal isk+=-
echo &isk &l:isk &g:isk
"---
set isk+=-
setglobal isk+=-
echo &isk &l:isk &g:isk
"---
set isk+=-,-
echo &isk &l:isk &g:isk
"---
set isk+=-
setlocal isk+=-,-
echo &isk &l:isk &g:isk
"---
set isk+=-
setglobal isk+=-,-
echo &isk &l:isk &g:isk
"---
set isk-=_
echo &isk &l:isk &g:isk
"---
set isk+=-
setlocal isk-=_
echo &isk &l:isk &g:isk
"---
set isk+=-
setglobal isk-=_
echo &isk &l:isk &g:isk
"---
set isk^=-
echo &isk &l:isk &g:isk
"---
set isk+=-
setlocal isk^=-
echo &isk &l:isk &g:isk
"---
set isk+=-
setglobal isk^=-
echo &isk &l:isk &g:isk
"---
set isk+=a-z
echo &isk &l:isk &g:isk
"---
set isk+=-
setlocal isk+=a-z
echo &isk &l:isk &g:isk
"---
set isk+=-
setglobal isk+=a-z
echo &isk &l:isk &g:isk
"---
set isk-=@
echo &isk &l:isk &g:isk
"---
set isk+=-
setlocal isk-=@
echo &isk &l:isk &g:isk
"---
set isk+=-
setglobal isk-=@
echo &isk &l:isk &g:isk
"---
set isk&
echo &isk &l:isk &g:isk
"---
set isk+=-
setlocal isk&
echo &isk &l:isk &g:isk
"---
set isk+=-
setglobal isk&
echo &isk &l:isk &g:isk
"---
set isk<
echo &isk &l:isk &g:isk
"---
set isk+=-
setlocal isk<
echo &isk &l:isk &g:isk
"---
set isk+=-
setglobal isk<
echo &isk &l:isk &g:isk
"---
set isk-=48-57
echo &isk &l:isk &g:isk
"---
set isk+=-
setlocal isk-=48-57
echo &isk &l:isk &g:isk
"---
set isk+=-
setglobal isk-=48-57
echo &isk &l:isk &g:isk
"---
set isk+=,
echo &isk &l:isk &g:isk
"---
set isk+=-
setlocal isk+=,
echo &isk &l:isk &g:isk
"---
set isk+=-
setglobal isk+=,
echo &isk &l:isk &g:isk
"---
set isk+=^_
echo &isk &l:isk &g:isk
"---
set isk+=-
setlocal isk+=^_
echo &isk &l:isk &g:isk
"---
set isk+=-
setglobal isk+=^_
echo &isk &l:isk &g:isk
"---
set isk=a,b isk+=c
echo &isk &l:isk &g:isk
"---
set isk+=-
setlocal isk=a,b isk+=c
echo &isk &l:isk &g:isk
"---
set isk+=-
setglobal isk=a,b isk+=c
echo &isk &l:isk &g:isk
"---
set isk?
setlocal isk?
setglobal isk?
set isk+=-
set isk?
setlocal isk=a
setglobal isk?
set isk?
"---
set isk=95
echo string(&isk) type(&isk) type(&g:isk) type(&l:isk)
"---
set isk+=-
enew
echo &isk &l:isk &g:isk
set isk+=:
bprevious
echo &isk &l:isk &g:isk
bnext
echo &isk
"---
setlocal isk+=-
enew
echo &isk &l:isk &g:isk
bprevious
echo &isk
"---
setglobal isk+=-
echo &isk
enew
echo &isk &l:isk &g:isk
bprevious
echo &isk
"---
set isk+=-
echo getbufvar('%', '&isk') getbufvar(bufnr('%'), '&iskeyword')
call setbufvar('%', '&isk', 'a-z')
echo &isk &g:isk
"---
set isk+=-
echo get(getbufinfo('%')[0], 'variables', {})
echo &isk
"---
set isk=a-z
echo charclass('-') charclass('a') charclass('A') charclass('_') charclass(' ') charclass('é') charclass('日') charclass('µ') charclass('.')
"---
set isk=@,48-57,_,192-255,-
echo charclass('-') charclass('a') charclass('A') charclass('_') charclass(' ') charclass('é') charclass('日') charclass('.')
"---
setlocal isk+=-
enew
echo charclass('-')
bprevious
echo charclass('-')
"---

let g:r = ''
try | execute 'iabbrev a-b xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('a-b', 'i', 1))
"---

let g:r = ''
try | execute 'iabbrev ab- xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('ab-', 'i', 1))
"---

let g:r = ''
try | execute 'iabbrev -ab xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('-ab', 'i', 1))
"---

let g:r = ''
try | execute 'iabbrev a.b xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('a.b', 'i', 1))
"---

let g:r = ''
try | execute 'iabbrev a/b xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('a/b', 'i', 1))
"---

let g:r = ''
try | execute 'iabbrev ab xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('ab', 'i', 1))
"---

let g:r = ''
try | execute 'iabbrev a b xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('a b', 'i', 1))
"---

let g:r = ''
try | execute 'iabbrev - xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('-', 'i', 1))
"---

let g:r = ''
try | execute 'iabbrev a- xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('a-', 'i', 1))
"---

let g:r = ''
try | execute 'iabbrev -a- xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('-a-', 'i', 1))
"---
set isk+=-
let g:r = ''
try | execute 'iabbrev a-b xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('a-b', 'i', 1))
"---
set isk+=-
let g:r = ''
try | execute 'iabbrev ab- xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('ab-', 'i', 1))
"---
set isk+=-
let g:r = ''
try | execute 'iabbrev -ab xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('-ab', 'i', 1))
"---
set isk+=-
let g:r = ''
try | execute 'iabbrev a.b xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('a.b', 'i', 1))
"---
set isk+=-
let g:r = ''
try | execute 'iabbrev a/b xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('a/b', 'i', 1))
"---
set isk+=-
let g:r = ''
try | execute 'iabbrev ab xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('ab', 'i', 1))
"---
set isk+=-
let g:r = ''
try | execute 'iabbrev a b xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('a b', 'i', 1))
"---
set isk+=-
let g:r = ''
try | execute 'iabbrev - xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('-', 'i', 1))
"---
set isk+=-
let g:r = ''
try | execute 'iabbrev a- xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('a-', 'i', 1))
"---
set isk+=-
let g:r = ''
try | execute 'iabbrev -a- xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('-a-', 'i', 1))
"---
set isk=a-z
let g:r = ''
try | execute 'iabbrev a-b xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('a-b', 'i', 1))
"---
set isk=a-z
let g:r = ''
try | execute 'iabbrev ab- xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('ab-', 'i', 1))
"---
set isk=a-z
let g:r = ''
try | execute 'iabbrev -ab xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('-ab', 'i', 1))
"---
set isk=a-z
let g:r = ''
try | execute 'iabbrev a.b xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('a.b', 'i', 1))
"---
set isk=a-z
let g:r = ''
try | execute 'iabbrev a/b xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('a/b', 'i', 1))
"---
set isk=a-z
let g:r = ''
try | execute 'iabbrev ab xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('ab', 'i', 1))
"---
set isk=a-z
let g:r = ''
try | execute 'iabbrev a b xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('a b', 'i', 1))
"---
set isk=a-z
let g:r = ''
try | execute 'iabbrev - xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('-', 'i', 1))
"---
set isk=a-z
let g:r = ''
try | execute 'iabbrev a- xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('a-', 'i', 1))
"---
set isk=a-z
let g:r = ''
try | execute 'iabbrev -a- xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('-a-', 'i', 1))
"---
set isk+=.,/
let g:r = ''
try | execute 'iabbrev a-b xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('a-b', 'i', 1))
"---
set isk+=.,/
let g:r = ''
try | execute 'iabbrev ab- xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('ab-', 'i', 1))
"---
set isk+=.,/
let g:r = ''
try | execute 'iabbrev -ab xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('-ab', 'i', 1))
"---
set isk+=.,/
let g:r = ''
try | execute 'iabbrev a.b xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('a.b', 'i', 1))
"---
set isk+=.,/
let g:r = ''
try | execute 'iabbrev a/b xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('a/b', 'i', 1))
"---
set isk+=.,/
let g:r = ''
try | execute 'iabbrev ab xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('ab', 'i', 1))
"---
set isk+=.,/
let g:r = ''
try | execute 'iabbrev a b xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('a b', 'i', 1))
"---
set isk+=.,/
let g:r = ''
try | execute 'iabbrev - xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('-', 'i', 1))
"---
set isk+=.,/
let g:r = ''
try | execute 'iabbrev a- xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('a-', 'i', 1))
"---
set isk+=.,/
let g:r = ''
try | execute 'iabbrev -a- xyz' | catch | let g:r = v:exception | endtry
echo g:r string(maparg('-a-', 'i', 1))
"---

call setline(1, 'foo-bar baz')
normal! gg0
echo expand('<cword>') expand('<cWORD>') expand('<cexpr>')
normal! 3l
echo expand('<cword>') expand('<cWORD>')
normal! 2l
echo expand('<cword>')
"---

call setline(1, 'a.b/c d')
normal! gg0
echo expand('<cword>') expand('<cWORD>') expand('<cexpr>')
normal! 3l
echo expand('<cword>') expand('<cWORD>')
normal! 2l
echo expand('<cword>')
"---

call setline(1, 'xx')
normal! gg0
echo expand('<cword>') expand('<cWORD>') expand('<cexpr>')
normal! 3l
echo expand('<cword>') expand('<cWORD>')
normal! 2l
echo expand('<cword>')
"---
set isk+=-
call setline(1, 'foo-bar baz')
normal! gg0
echo expand('<cword>') expand('<cWORD>') expand('<cexpr>')
normal! 3l
echo expand('<cword>') expand('<cWORD>')
normal! 2l
echo expand('<cword>')
"---
set isk+=-
call setline(1, 'a.b/c d')
normal! gg0
echo expand('<cword>') expand('<cWORD>') expand('<cexpr>')
normal! 3l
echo expand('<cword>') expand('<cWORD>')
normal! 2l
echo expand('<cword>')
"---
set isk+=-
call setline(1, 'xx')
normal! gg0
echo expand('<cword>') expand('<cWORD>') expand('<cexpr>')
normal! 3l
echo expand('<cword>') expand('<cWORD>')
normal! 2l
echo expand('<cword>')
"---
set isk=a-z
call setline(1, 'foo-bar baz')
normal! gg0
echo expand('<cword>') expand('<cWORD>') expand('<cexpr>')
normal! 3l
echo expand('<cword>') expand('<cWORD>')
normal! 2l
echo expand('<cword>')
"---
set isk=a-z
call setline(1, 'a.b/c d')
normal! gg0
echo expand('<cword>') expand('<cWORD>') expand('<cexpr>')
normal! 3l
echo expand('<cword>') expand('<cWORD>')
normal! 2l
echo expand('<cword>')
"---
set isk=a-z
call setline(1, 'xx')
normal! gg0
echo expand('<cword>') expand('<cWORD>') expand('<cexpr>')
normal! 3l
echo expand('<cword>') expand('<cWORD>')
normal! 2l
echo expand('<cword>')
"---
set isk+=.,/
call setline(1, 'foo-bar baz')
normal! gg0
echo expand('<cword>') expand('<cWORD>') expand('<cexpr>')
normal! 3l
echo expand('<cword>') expand('<cWORD>')
normal! 2l
echo expand('<cword>')
"---
set isk+=.,/
call setline(1, 'a.b/c d')
normal! gg0
echo expand('<cword>') expand('<cWORD>') expand('<cexpr>')
normal! 3l
echo expand('<cword>') expand('<cWORD>')
normal! 2l
echo expand('<cword>')
"---
set isk+=.,/
call setline(1, 'xx')
normal! gg0
echo expand('<cword>') expand('<cWORD>') expand('<cexpr>')
normal! 3l
echo expand('<cword>') expand('<cWORD>')
normal! 2l
echo expand('<cword>')
"---

echo matchfuzzy(['a-b', 'ab', 'a_b', 'a.b', 'xa-b'], 'ab')
echo matchfuzzypos(['a-b', 'ab', 'a_b', 'a.b', 'xa-b'], 'ab')
echo matchfuzzy(['foo-bar', 'foo bar', 'fooBar', 'foo.bar'], 'fb')
"---
set isk+=-
echo matchfuzzy(['a-b', 'ab', 'a_b', 'a.b', 'xa-b'], 'ab')
echo matchfuzzypos(['a-b', 'ab', 'a_b', 'a.b', 'xa-b'], 'ab')
echo matchfuzzy(['foo-bar', 'foo bar', 'fooBar', 'foo.bar'], 'fb')
"---
set isk=a-z,@-@
echo matchfuzzy(['a-b', 'ab', 'a_b', 'a.b', 'xa-b'], 'ab')
echo matchfuzzypos(['a-b', 'ab', 'a_b', 'a.b', 'xa-b'], 'ab')
echo matchfuzzy(['foo-bar', 'foo bar', 'fooBar', 'foo.bar'], 'fb')
"---

call setline(1, ['foo-bar baz', 'int x-y;'])
normal! gg0
echo searchdecl('bar') searchdecl('x', 1) line('.') col('.')
"---

call setline(1, ['foo-bar baz', 'int x-y;', 'x-y'])
normal! G0
echo searchdecl('x-y') line('.') col('.')
"---
set isk+=-
call setline(1, ['foo-bar baz', 'int x-y;'])
normal! gg0
echo searchdecl('bar') searchdecl('x', 1) line('.') col('.')
"---
set isk+=-
call setline(1, ['foo-bar baz', 'int x-y;', 'x-y'])
normal! G0
echo searchdecl('x-y') line('.') col('.')
"---
set isk=a-z
call setline(1, ['foo-bar baz', 'int x-y;'])
normal! gg0
echo searchdecl('bar') searchdecl('x', 1) line('.') col('.')
"---
set isk=a-z
call setline(1, ['foo-bar baz', 'int x-y;', 'x-y'])
normal! G0
echo searchdecl('x-y') line('.') col('.')
"---

cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'foo-bar baz'\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---

cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'foo-bar baz'\<C-W>\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---

cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'foo-bar baz'\<C-W>\<C-W>\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---

cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'a.b/c d'\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---

cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'a.b/c d'\<C-W>\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---

cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'a.b/c d'\<C-W>\<C-W>\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---

cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'xé-ü 日本'\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---

cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'xé-ü 日本'\<C-W>\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---

cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'xé-ü 日本'\<C-W>\<C-W>\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---
set isk+=-
cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'foo-bar baz'\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---
set isk+=-
cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'foo-bar baz'\<C-W>\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---
set isk+=-
cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'foo-bar baz'\<C-W>\<C-W>\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---
set isk+=-
cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'a.b/c d'\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---
set isk+=-
cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'a.b/c d'\<C-W>\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---
set isk+=-
cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'a.b/c d'\<C-W>\<C-W>\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---
set isk+=-
cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'xé-ü 日本'\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---
set isk+=-
cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'xé-ü 日本'\<C-W>\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---
set isk+=-
cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'xé-ü 日本'\<C-W>\<C-W>\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---
set isk=a-z
cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'foo-bar baz'\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---
set isk=a-z
cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'foo-bar baz'\<C-W>\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---
set isk=a-z
cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'foo-bar baz'\<C-W>\<C-W>\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---
set isk=a-z
cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'a.b/c d'\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---
set isk=a-z
cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'a.b/c d'\<C-W>\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---
set isk=a-z
cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'a.b/c d'\<C-W>\<C-W>\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---
set isk=a-z
cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'xé-ü 日本'\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---
set isk=a-z
cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'xé-ü 日本'\<C-W>\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---
set isk=a-z
cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'xé-ü 日本'\<C-W>\<C-W>\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---
set isk+=32
cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'foo-bar baz'\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---
set isk+=32
cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'foo-bar baz'\<C-W>\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---
set isk+=32
cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'foo-bar baz'\<C-W>\<C-W>\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---
set isk+=32
cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'a.b/c d'\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---
set isk+=32
cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'a.b/c d'\<C-W>\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---
set isk+=32
cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'a.b/c d'\<C-W>\<C-W>\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---
set isk+=32
cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'xé-ü 日本'\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---
set isk+=32
cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'xé-ü 日本'\<C-W>\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
"---
set isk+=32
cnoremap <F5> <Cmd>let g:l = getcmdline()<CR>
call feedkeys(":echo 'xé-ü 日本'\<C-W>\<C-W>\<C-W>\<F5>\<Esc>", 'xt')
echo string(g:l)
