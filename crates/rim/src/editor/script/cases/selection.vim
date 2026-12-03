set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G9|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3-f)cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G10|"
execute "normal! gvfa"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! lry"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G1|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! H\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G9|"
execute "normal! vge"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G1|"
execute "normal! vO"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2Hgu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G5|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! o>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G3|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3$OT(OgN\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G10|"
execute "normal! gvgg,O{"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gk<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G3|"
execute "normal! gv{"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! it\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G2|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! _\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G10|"
execute "normal! VB3wl"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! x"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G3|"
execute "normal! vb2,F}"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G1|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ;cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G1|"
execute "normal! gvab2w\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G1|"
execute "normal! \<C-v>w}VO"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Ains\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G10|"
execute "normal! v+i("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gN3$snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G6|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2$gnFep"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G2|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! H3+Tx(\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G10|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! lasIins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G9|"
execute "normal! gvo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gva\"~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G9|"
execute "normal! \<C-v>OO"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2Bh3_ry"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G2|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gN}\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G8|"
execute "normal! v+O^-3\<CR>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G2|"
execute "normal! v\<BS>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! t F 1vD"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G1|"
execute "normal! \<C-v>\<CR>2v0"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! |Iins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G8|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2\<CR>HF]d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G1|"
execute "normal! gv{T]t]"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G7|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Space>F'3B^$u"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G2|"
execute "normal! v2\<Space>isegkCnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G8|"
execute "normal! v3_"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G2|"
execute "normal! vOTbry"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G4|"
execute "normal! \<C-v>$2gkis>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G7|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3,gNV\<Space>F(~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G2|"
execute "normal! vo,2^P"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G2|"
execute "normal! V3ei[$f "
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<BS>x"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G2|"
execute "normal! \<C-v>Te+3k"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2H2%gJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G5|"
execute "normal! vawx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G7|"
execute "normal! voa{as"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! |Wx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G6|"
execute "normal! \<C-v>2Bt["
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! x"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G3|"
execute "normal! v_t F[$"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G1|"
execute "normal! vj3("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 0gu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G4|"
execute "normal! vw2v\<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! J"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G10|"
execute "normal! vLf)1vRnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G1|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3bt vry"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 5G10|"
execute "normal! gv|2\<CR>gk"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G10|"
execute "normal! v3^2)1v)\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G9|"
execute "normal! v(iWe"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! asi\"X"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G3|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! jh\<C-v>OIins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G4|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! o2LJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G2|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! awi'Iins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G3|"
execute "normal! vT}2^\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G9|"
execute "normal! \<C-v>V1va["
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! o<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G4|"
execute "normal! vgnap"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! E3BY"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G3|"
execute "normal! vgv\<CR>D"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G4|"
execute "normal! V\<C-v>3H"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G2|"
execute "normal! \<C-v>Oef["
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! P"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G2|"
execute "normal! V2v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G9|"
execute "normal! gvg_"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ry"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G7|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Bg~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G1|"
execute "normal! VasL,o"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! T)x"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G6|"
execute "normal! v,M2gge"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! t\"gJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G9|"
execute "normal! \<C-v>F}oD"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G6|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gv3\<Space>\<BS>v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G10|"
execute "normal! v3w"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2^gU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 5G10|"
execute "normal! gv|"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G6|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3,ED"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G10|"
execute "normal! gva[V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2v3,2H\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G10|"
execute "normal! Vfo2{2k\<CR>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 2G2|"
execute "normal! gv2vVf{>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G4|"
execute "normal! gvw2\<CR>G"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G8|"
execute "normal! vgN"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gn-3$U"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G6|"
execute "normal! vibTbWi("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! U"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G9|"
execute "normal! v^F["
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! f)1v2vSnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G5|"
execute "normal! v3ljsnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G3|"
execute "normal! vibt{1vWT{"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Iins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G9|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! foT'gvT\"2}\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G10|"
execute "normal! gvFa;gN"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! iWF(~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G7|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! F)ip2\<CR>y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G3|"
execute "normal! vTbo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<BS>\<C-v>U"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G4|"
execute "normal! v,"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! F)\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G4|"
execute "normal! V0"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2ggT)gu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G7|"
execute "normal! Vgk\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G5|"
execute "normal! \<C-v>tbgk"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Wg_P"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G7|"
execute "normal! \<C-v>Ejx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G9|"
execute "normal! vip"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 1vipp"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G6|"
execute "normal! \<C-v>-f'"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! g~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G5|"
execute "normal! v2k)"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! G2$~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G6|"
execute "normal! V\<BS>gecnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G8|"
execute "normal! \<C-v>}"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gj%gU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G6|"
execute "normal! vf["
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G2|"
execute "normal! V2jgN-oJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G1|"
execute "normal! \<C-v>3+"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Ot ;\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G3|"
execute "normal! vtx\<Space>gk~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G2|"
execute "normal! gv2_aw2-"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! J"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G5|"
execute "normal! vBF}apP"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G3|"
execute "normal! vt]gekjp"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G1|"
execute "normal! \<C-v>%G3Hi{"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! u"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G3|"
execute "normal! vO;"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2vT -Snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G1|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! -Iins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G7|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ggt {o0gU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G9|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ggp"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G8|"
execute "normal! V\<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2}o<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 6G6|"
execute "normal! \<C-v>\<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! w2vrx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G3|"
execute "normal! \<C-v>tbgjh"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G4|"
execute "normal! v3e"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! T)\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G3|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! F\"d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G10|"
execute "normal! \<C-v>1voV"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! x"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G9|"
execute "normal! \<C-v>\<CR>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! X"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G3|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ;2\<BS>+E\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G3|"
execute "normal! v|L{"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G8|"
execute "normal! voOGV"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2l\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G2|"
execute "normal! gv$Ta"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G4|"
execute "normal! v|W"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! p"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G2|"
execute "normal! gva(ipJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 3G8|"
execute "normal! vgj2{)"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! bF)g?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G2|"
execute "normal! v3Mt["
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Fa}J"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G2|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! l3gj\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G6|"
execute "normal! v2kO\<Space>iW\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G10|"
execute "normal! v_h"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3}f(d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G6|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! f oBt {X"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G9|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! _3\<CR>3WGAins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G9|"
execute "normal! \<C-v>2%\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G5|"
execute "normal! vH"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2ggSnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G5|"
execute "normal! vb2g_"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2,%gvSnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G2|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! -Oa{>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G10|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2vib\<CR>p"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G10|"
execute "normal! vTbb"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! }E\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G8|"
execute "normal! vFxF}2H^X"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G7|"
execute "normal! vWo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! a(f'x"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G5|"
execute "normal! V2g_2+2_a\""
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G6|"
execute "normal! v3g_|"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3EP"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G5|"
execute "normal! vf\"gna'"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! H\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G4|"
execute "normal! v_"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! vTx2gjgnu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G4|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! v}p"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G5|"
execute "normal! vTb"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! (OSnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G10|"
execute "normal! gv2gkF)gjgu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G2|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! taRnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G6|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! oRnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G3|"
execute "normal! vTo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! VbfevJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G10|"
execute "normal! VOool^Cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G2|"
execute "normal! vvge}\<CR>Cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 6G4|"
execute "normal! V},"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G5|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ggIins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G9|"
execute "normal! v2\<BS>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Og_oIins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G10|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! kP"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G2|"
execute "normal! vvE"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G3|"
execute "normal! gvv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! (cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G5|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! T\"OU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G9|"
execute "normal! vo|D"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G8|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3gegJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G4|"
execute "normal! v2w"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G1|"
execute "normal! vvte3H"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Rnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G4|"
execute "normal! gv\<C-v>0"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! oF]od"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G9|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! T |+FaX"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G4|"
execute "normal! \<C-v>isO3kO"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! rz"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G4|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gna(OgnIins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 6G10|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! og_}ogU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G1|"
execute "normal! \<C-v>o"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! j+U"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G7|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ltxO3%\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G4|"
execute "normal! \<C-v>\<Space>3{"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3gkgey"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 2G7|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! O2HitOx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G1|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ;kx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G1|"
execute "normal! \<C-v>2M"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G4|"
execute "normal! gvB3-2wa'+\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G5|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2v2$Iins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 2G6|"
execute "normal! gv2;HO2\<BS>P"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G4|"
execute "normal! vit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! OgJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G7|"
execute "normal! v2}"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2Ggnawy"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G6|"
execute "normal! gvt]Fa3;\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G6|"
execute "normal! \<C-v>2+2E"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! |3MgJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G1|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! F(abf{2Easd"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G4|"
execute "normal! v3l"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G6|"
execute "normal! vo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3)p"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G6|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 03gjGGgU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G6|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2\<Space>O3^F]T\"Snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G1|"
execute "normal! vl2^0"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G10|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! F(1v2\<CR>taP"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G9|"
execute "normal! v\<C-v>f($U"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 5G9|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! v\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G3|"
execute "normal! V2\<Space>Rnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G4|"
execute "normal! gv2\<Space>2vggtx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G4|"
execute "normal! gvab"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! $g?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G3|"
execute "normal! vt(\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 6G3|"
execute "normal! VF}b"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! {g_\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G7|"
execute "normal! V3}gkO3^"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! +gu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G8|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! BX"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G3|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! EY"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G7|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ibIins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G3|"
execute "normal! vwfeV"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3_d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G1|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! OBe\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G5|"
execute "normal! vT'"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G7|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! to2v2+<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G6|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2l_to3,>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G5|"
execute "normal! VT]"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gvat\<BS>|Y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G10|"
execute "normal! v\<Space>Rnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G2|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! }Wgu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G1|"
execute "normal! \<C-v>1vgj"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 5G10|"
execute "normal! vt)"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G8|"
execute "normal! V0\<Space>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3gkIins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G9|"
execute "normal! V2ge"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! fb2\<Space>gU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G7|"
execute "normal! vMt(o-B"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! g?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G6|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! taL>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 4G4|"
execute "normal! v2%"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2gga{o2j\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G3|"
execute "normal! \<C-v>}at|"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3eHgu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G2|"
execute "normal! vo3\<CR>snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G6|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gj3(a(gu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 3G10|"
execute "normal! vOf{snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G6|"
execute "normal! gvO\<C-v>3;Wcnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G8|"
execute "normal! \<C-v>\<CR>}o^"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! >"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G10|"
execute "normal! vO"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<C-v>F\">"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G3|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! OX"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G6|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2b\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G10|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3gg}X"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G9|"
execute "normal! \<C-v>g_Tei'"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gkb\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G4|"
execute "normal! vi[|E3g_f(U"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G6|"
execute "normal! vk"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Tx,snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G4|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! %2gj}\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G2|"
execute "normal! vW2wgnx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G5|"
execute "normal! vHgei[k"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! J"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 5G9|"
execute "normal! v,"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! f t\">"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G1|"
execute "normal! gv2\<Space>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G8|"
execute "normal! v_%3\<CR>y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G7|"
execute "normal! v3(2Wa{g_O"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! X"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G8|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! g_OSnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G7|"
execute "normal! \<C-v>%o"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! i[2vgU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G2|"
execute "normal! vFbJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G10|"
execute "normal! Vi("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! O<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G4|"
execute "normal! gvOcnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G1|"
execute "normal! \<C-v>3M"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! vf[Ou"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G9|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2{\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G10|"
execute "normal! vF]"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G2|"
execute "normal! vo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G1|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! tx+ogn2hp"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G2|"
execute "normal! gvfb"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! x"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G4|"
execute "normal! \<C-v>h2)3(f(B"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G3|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2vRnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G7|"
execute "normal! vOl03L3gg"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G10|"
execute "normal! \<C-v>3Bg?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G8|"
execute "normal! VjT[oi'"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G5|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! isd"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G8|"
execute "normal! va'"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G1|"
execute "normal! v3H"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G7|"
execute "normal! v3_"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! G{3+\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G6|"
execute "normal! vh"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G4|"
execute "normal! VfxB"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Iins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G10|"
execute "normal! V3g_"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2EFbgJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G1|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2g_\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G8|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! o-gu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G1|"
execute "normal! \<C-v>F}ge0"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Iins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G4|"
execute "normal! v|)"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! $\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G10|"
execute "normal! \<C-v>3\<Space>2bisi[Wx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G2|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2eAins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G3|"
execute "normal! vfa2e2vj"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! H\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G4|"
execute "normal! v2E"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! to\<CR>3\<BS>snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G6|"
execute "normal! vf i'fb|h\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G4|"
execute "normal! \<C-v>2)0atW3)Y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G9|"
execute "normal! \<C-v>3M)P"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G2|"
execute "normal! gvfoF}Y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G9|"
execute "normal! Vt]()2+"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ap<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G3|"
execute "normal! V;F\""
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! a'vSnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G8|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! i\"Fagv3G\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G4|"
execute "normal! VF'"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! X"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G1|"
execute "normal! \<C-v>(3j\<C-v>0"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Mp"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 5G8|"
execute "normal! gv3,2L"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! J"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G7|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3LFbhlaW\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G1|"
execute "normal! V3{F)2W"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! x"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G8|"
execute "normal! VbFx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! GRnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G8|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! }jy"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G8|"
execute "normal! v3G3$Ains\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G2|"
execute "normal! v\<BS>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G1|"
execute "normal! V2;"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! f{gna[Ains\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G1|"
execute "normal! vT{aW3}x"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G6|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Togvvat|U"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G1|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3^)3+3-3gk\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G5|"
execute "normal! v2gj^B_2l"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Iins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G8|"
execute "normal! \<C-v>H"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3L(Snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G5|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gjo\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G6|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! T a'T)\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G9|"
execute "normal! v\<C-v>|3BgN"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2{p"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G5|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! |P"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G6|"
execute "normal! gv2geEp"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G6|"
execute "normal! v)"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! i(x"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G7|"
execute "normal! V2w3;h"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! od"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G6|"
execute "normal! v3M3%v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Space>ibsnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G3|"
execute "normal! V2)f[e"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G8|"
execute "normal! v3_t g_"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! >"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G5|"
execute "normal! VE|3j3Wa[U"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G7|"
execute "normal! Vg_"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G7|"
execute "normal! \<C-v>MT)3kap"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 4G7|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! t{<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G1|"
execute "normal! \<C-v>Hgn1v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! O~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G3|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! +;gu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G7|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Oocnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G5|"
execute "normal! vap"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G7|"
execute "normal! v2gg2h"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G4|"
execute "normal! V2boT{"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G6|"
execute "normal! \<C-v>Oo2\<BS>ogU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G6|"
execute "normal! gvf\""
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! f[2lAins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G7|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3\<Space>+Cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G9|"
execute "normal! v-F}"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ggOa'\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G5|"
execute "normal! ve"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Txy"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G5|"
execute "normal! \<C-v>g_"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! u"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G1|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ef]\<CR>gJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G8|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! f(k>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G7|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! F(\<BS>p"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G7|"
execute "normal! gv3M2E3gj"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! <"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G5|"
execute "normal! V3M"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! P"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G7|"
execute "normal! voO3}Fa"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! U"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G4|"
execute "normal! vt{ok2b"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! teCnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G7|"
execute "normal! v{Mrx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G6|"
execute "normal! vgj"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G1|"
execute "normal! v\<CR>\<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! a'\<C-v>Cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G9|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! +^T[p"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G9|"
execute "normal! \<C-v>F{"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! T OoRnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G4|"
execute "normal! \<C-v>)"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G3|"
execute "normal! v(O)3;bX"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G9|"
execute "normal! v3b"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3,3kIins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G4|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Fbfa2,Rnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G10|"
execute "normal! vF'ipo\<BS>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Ox"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G4|"
execute "normal! \<C-v>ge3\<CR>M2ge"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! p"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G6|"
execute "normal! vH2G"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Rnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G5|"
execute "normal! v)$2j^<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G4|"
execute "normal! vF'o"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ^d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G10|"
execute "normal! v,2;eORnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G9|"
execute "normal! v\<CR>b%"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! txSnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G1|"
execute "normal! Vvi{Te)"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! V\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G6|"
execute "normal! gv\<CR>\<Space>o+"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! g?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G6|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Od"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G6|"
execute "normal! \<C-v>oi["
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! it2$y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G7|"
execute "normal! gva["
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! <"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G1|"
execute "normal! \<C-v>BM"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! g~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G4|"
execute "normal! Vgn,"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! _>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G4|"
execute "normal! v;|t'3Go"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G10|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! T}fx3gkgu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G2|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2^Olp"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G10|"
execute "normal! gv3gk"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! J"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G8|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3$i\"3jO2wcnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G3|"
execute "normal! \<C-v>hit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G10|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3Md"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G8|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! i[o\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G5|"
execute "normal! vf]geg?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G9|"
execute "normal! gvgv\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G6|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! o+\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G9|"
execute "normal! \<C-v>Vv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! f'gNy"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G9|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! oGl2g_Y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G10|"
execute "normal! vaW|2;3-\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G3|"
execute "normal! v2-"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! oi'gu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G10|"
execute "normal! v3+{gN"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! p"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G1|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Space>^a{1vRnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G9|"
execute "normal! v3gj|"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2Hf'3lD"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G1|"
execute "normal! vit,3l2v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ory"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G10|"
execute "normal! V\<C-v>H"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3\<Space>gJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G2|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3(>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G5|"
execute "normal! Vit3^2b3j1v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! <"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G3|"
execute "normal! va\"Oi'gNTb"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G5|"
execute "normal! \<C-v>o\<BS>|2(U"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G10|"
execute "normal! vG"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G7|"
execute "normal! v^3g_d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G6|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! F]>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G7|"
execute "normal! V3%"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ou"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G1|"
execute "normal! gv2+"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2wjJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G9|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2h\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G8|"
execute "normal! v1v(2{i("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3}P"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G10|"
execute "normal! V2Be"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! w03\<Space>gu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G10|"
execute "normal! vt\"snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G1|"
execute "normal! v3ggT D"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G5|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2hgJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 2G5|"
execute "normal! VVt)"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! MgNg_gJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G1|"
execute "normal! vo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! {_\<CR>gu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G10|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! -Tb3\<CR>T{i(g?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G6|"
execute "normal! vggsnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G4|"
execute "normal! vgeo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! a'\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G3|"
execute "normal! \<C-v>i{"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G10|"
execute "normal! vibgvMfxf \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G3|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! $3g_a\"\<CR>Lcnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G7|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<C-v>Ains\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G3|"
execute "normal! \<C-v>BO"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2,\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G7|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3_g_2bOg?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G9|"
execute "normal! gv-"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<CR>Rnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G1|"
execute "normal! v)iwat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 0l\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G8|"
execute "normal! gvta2)^2GgkIins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G7|"
execute "normal! vf 2k"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! %Iins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G4|"
execute "normal! v\<CR>3B\<C-v>Ltogu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G9|"
execute "normal! gv2M\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G4|"
execute "normal! \<C-v>b%jH"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! BgU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G8|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ^gnf{\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G8|"
execute "normal! vLg_"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! U"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G4|"
execute "normal! vB"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G6|"
execute "normal! v^"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! f]3g__gu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G3|"
execute "normal! v1vB"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! w\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 3G9|"
execute "normal! visFo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! F]ge~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G9|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! f)<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G5|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! T{F]t[\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G7|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ef'Cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G2|"
execute "normal! vfb3}e"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ;u"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G1|"
execute "normal! vf{\<BS>ab"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G3|"
execute "normal! v3h"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! T\"oU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G9|"
execute "normal! vV+e"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G9|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! O\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G4|"
execute "normal! vt "
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ip2LggbSnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G1|"
execute "normal! \<C-v>OMO02-U"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G5|"
execute "normal! \<C-v>\<BS>3h\<CR>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G4|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Ma(u"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G6|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! f}i[F]g~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G1|"
execute "normal! \<C-v>o"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 0gjAins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G8|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ;2w1vOTeX"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G4|"
execute "normal! vT]F(at"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! b\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G9|"
execute "normal! gvO3("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gk^iwSnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G7|"
execute "normal! gv,"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! jAins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G2|"
execute "normal! voo\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G5|"
execute "normal! vgnta("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! wcnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G3|"
execute "normal! Vj"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! P"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 1G9|"
execute "normal! \<C-v>a(2$+y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G10|"
execute "normal! va[2LgJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G10|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ashgJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G2|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3M3Wk\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G3|"
execute "normal! gv-3gk0O{gU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G8|"
execute "normal! gvi\"o"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gn;p"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G1|"
execute "normal! va{geh3b\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G7|"
execute "normal! \<C-v>gv\<CR>gkD"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G4|"
execute "normal! vO"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2k1vd"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G10|"
execute "normal! vo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! aWipd"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G9|"
execute "normal! v\<Space>2;2HO3MP"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G1|"
execute "normal! gv2%To"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ,2g_tod"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G4|"
execute "normal! V2\<CR>oT\"O~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G4|"
execute "normal! v1v1vowSnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G10|"
execute "normal! va'|2%_U"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G2|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2Lip\<C-v>2BEg?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G4|"
execute "normal! VVFa"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2G2%tbgu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G3|"
execute "normal! gvf{o3gg"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ib\<CR>\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 5G4|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Wj3{\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G5|"
execute "normal! vgn"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G4|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! k+Fod"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G7|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! T{t]isSnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G1|"
execute "normal! \<C-v>OTeasa\"2)"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G5|"
execute "normal! gv\<Space>a\"3gjP"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G5|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! w\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G6|"
execute "normal! Vvg~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G4|"
execute "normal! VGt(Y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G7|"
execute "normal! \<C-v>o_"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! t F]T[\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G8|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! f]T\"\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G5|"
execute "normal! gv2MitW"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 1vis~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G3|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! t[2Lgjsnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G5|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! F{2EO3gerx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G8|"
execute "normal! vgN2kF(o"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Space>u"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G1|"
execute "normal! V("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gn2h\<C-v>HAins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G2|"
execute "normal! V%2vAins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G2|"
execute "normal! vgN-"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! waWgU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G7|"
execute "normal! vaw"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! t[gk3)3;~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G1|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! OF}J"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G1|"
execute "normal! \<C-v>3%F "
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<C-v>oLY"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G4|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2v~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G10|"
execute "normal! V^fo$a{"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G1|"
execute "normal! vitfa\<C-v>Y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G4|"
execute "normal! v2G2)O"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Oi[Ains\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G1|"
execute "normal! vOaWaw"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Iins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G8|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2Egv2HX"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G4|"
execute "normal! V1v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! fagNWCnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G6|"
execute "normal! \<C-v>fb"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3jggIins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G2|"
execute "normal! vaW3H"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! T'd"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G3|"
execute "normal! VfeY"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G8|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gn\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G7|"
execute "normal! Vap}\<C-v>3G\<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! p"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G5|"
execute "normal! vi\"3gj"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! l3ge\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G2|"
execute "normal! gv1vB"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G1|"
execute "normal! vgv2LkCnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G4|"
execute "normal! vFx^"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! t\"x"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G8|"
execute "normal! gvE2H"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! }ggrz"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G3|"
execute "normal! vo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! og_1v,snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G3|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2lgJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G4|"
execute "normal! vggh"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G4|"
execute "normal! \<C-v>EB"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! -V3(Rnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G7|"
execute "normal! v2$"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 0rz"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G10|"
execute "normal! vBgg"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! MCnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G1|"
execute "normal! vO"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2,ep"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G3|"
execute "normal! vf'3gj%g?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G9|"
execute "normal! vTo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! X"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G2|"
execute "normal! vlg~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 5G3|"
execute "normal! V0"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2)X"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G6|"
execute "normal! V,aWFe"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! h\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G10|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! FeT{aw3+;Snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G5|"
execute "normal! visF}gg"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! >"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G3|"
execute "normal! Vwa{>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G7|"
execute "normal! \<C-v>0\<Space>a{\<C-v>X"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 2G9|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2\<BS>>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G6|"
execute "normal! vOt)"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! U"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G10|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gvSnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 3G6|"
execute "normal! vHggF)2\<BS>x"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G9|"
execute "normal! gvis"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Space>{>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G10|"
execute "normal! \<C-v>gN"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! a[\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G1|"
execute "normal! \<C-v>3("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 0hMt >"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G8|"
execute "normal! V0a'3\<BS>y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G9|"
execute "normal! v(at"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! t]f\"cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G3|"
execute "normal! V\<C-v>e3gex"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G7|"
execute "normal! \<C-v>Fa3H"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 1vTaCnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G7|"
execute "normal! vFx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Mo3jiwRnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G4|"
execute "normal! vf]apOU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G7|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! T[)2%>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G5|"
execute "normal! gvkO2\<BS>3b"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! fax"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G9|"
execute "normal! vibas"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! -p"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G9|"
execute "normal! vT'"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G10|"
execute "normal! vT p"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G3|"
execute "normal! vO2}"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G2|"
execute "normal! gvv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! a\"ipMhRnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G7|"
execute "normal! \<C-v>Hg_FbT}2E"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! <"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G2|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2Bv\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G4|"
execute "normal! vgegnM"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gegU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G4|"
execute "normal! \<C-v>EFeit_2_Cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G10|"
execute "normal! v;OO2$"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2}<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G3|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3b0g_rz"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G7|"
execute "normal! V}gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! x"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G8|"
execute "normal! \<C-v>03%foa(D"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G5|"
execute "normal! \<C-v>ap3bF)FbF[P"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G3|"
execute "normal! gv2kHgu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G3|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! -as3(p"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G5|"
execute "normal! v2\<Space>_oge"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3Wcnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G3|"
execute "normal! vfb+y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G9|"
execute "normal! vgn2H3{}"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G4|"
execute "normal! v$2$3l2%Cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G9|"
execute "normal! gv_gg|gg3geg~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G7|"
execute "normal! gvG0g_o"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! g?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G7|"
execute "normal! \<C-v>3E"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! (2%2%fo<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 3G4|"
execute "normal! v}"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G9|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! )y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G10|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3M2e2+3%gjAins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G2|"
execute "normal! V1v+"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! g?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G9|"
execute "normal! v\<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! };O>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G4|"
execute "normal! vi\""
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! o\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G8|"
execute "normal! \<C-v>awAins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G4|"
execute "normal! gv2_"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2\<CR>g~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G9|"
execute "normal! vgN2(gg2L"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! f}Cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G7|"
execute "normal! v0gj3}3WgeJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G7|"
execute "normal! \<C-v>T i(G$"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G1|"
execute "normal! vl+awB{"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G9|"
execute "normal! gv3gg2\<Space>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Iins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G3|"
execute "normal! gvgg"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! (>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G8|"
execute "normal! VF]kF}<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G2|"
execute "normal! v_T[ibT]\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G7|"
execute "normal! \<C-v>i(ey"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G4|"
execute "normal! VMiw"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3^2lRnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G7|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! vgnvg?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G8|"
execute "normal! V\<Space>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gvTe^3GIins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 1G6|"
execute "normal! \<C-v>;Tx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! wy"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G8|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! aw\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G1|"
execute "normal! v0gj"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! x"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G3|"
execute "normal! v+H"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2gjy"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G2|"
execute "normal! vt]a(F(O"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G8|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3%i{ab\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G9|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! OF{a\"wRnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G5|"
execute "normal! viw2B2ge"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3_1vD"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G1|"
execute "normal! VeT{1viwgu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G5|"
execute "normal! \<C-v>}2E2ET \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G7|"
execute "normal! gvh"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G3|"
execute "normal! vO"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! x"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G8|"
execute "normal! \<C-v>T)jV3k2,"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! x"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G10|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! i[){EAins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G6|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! LaW$\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 1G3|"
execute "normal! vitoF]T\"_"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G4|"
execute "normal! VOl"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G4|"
execute "normal! \<C-v>te3gjO2kOJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G1|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3Hgg\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 2G10|"
execute "normal! Vi(is"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2vry"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G6|"
execute "normal! v2g_\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G7|"
execute "normal! \<C-v>f esnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 2G1|"
execute "normal! gv2+Tb2gg"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G2|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! L_\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G6|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! tbFb\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G5|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! O)2,2,bIins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G6|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2-at2\<BS>2gjP"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 5G10|"
execute "normal! vat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gey"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G1|"
execute "normal! vL3geo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! hgggJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G7|"
execute "normal! v|2--e2;"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G3|"
execute "normal! v0f(-0"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! OCnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G9|"
execute "normal! Vf("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! wSnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G4|"
execute "normal! v2gk2Gas"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! BCnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G2|"
execute "normal! vESnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G7|"
execute "normal! v\<Space>~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G9|"
execute "normal! VoL}3}i[gJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G1|"
execute "normal! vGibg~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G3|"
execute "normal! v%\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G1|"
execute "normal! vgg$;"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G3|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! M3_d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G1|"
execute "normal! vgNV,ry"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G4|"
execute "normal! v%gN-Fa<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G4|"
execute "normal! vg_%it\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G4|"
execute "normal! v2;TbjJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G9|"
execute "normal! vw"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Rnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G9|"
execute "normal! v3\<Space>\<CR>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ,cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G5|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ,2+EFx\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G8|"
execute "normal! vt{f}B"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gvi'Cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G8|"
execute "normal! v2\<BS>fo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! a'f(gk<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G2|"
execute "normal! v2%"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 0P"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G5|"
execute "normal! Vi(3gg"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! GX"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G7|"
execute "normal! Vib3+3eFa"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! -Cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G6|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! f\"Rnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 5G3|"
execute "normal! v2\<BS>gkOgJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G3|"
execute "normal! gvE"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! bP"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G5|"
execute "normal! \<C-v>%3((2+wIins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G9|"
execute "normal! gvW"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gv%2g__Snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G3|"
execute "normal! v3Ml"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G9|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! F[a\"2vRnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G3|"
execute "normal! \<C-v>t'"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gjibi(gu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G7|"
execute "normal! v}F]2E"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! %2Bg~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G3|"
execute "normal! vgNofb"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 0Ains\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G6|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! og~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G3|"
execute "normal! \<C-v>3b3;3,a{"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! J"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G4|"
execute "normal! v)o"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! X"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G2|"
execute "normal! \<C-v>apT("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Btxgu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G10|"
execute "normal! vo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2MAins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G3|"
execute "normal! v2WfeP"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G5|"
execute "normal! gvib"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! hTasnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G2|"
execute "normal! \<C-v>Ot'\<BS>a'"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! U"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G1|"
execute "normal! V3h\<CR>olk\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G8|"
execute "normal! vL3{it"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2LLy"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G5|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<C-v>gj\<C-v>y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G10|"
execute "normal! \<C-v>2(o"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G1|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! W3\<CR>0Lsnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G7|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3j^H2kfb~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G5|"
execute "normal! vf]"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Wfa2e\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G3|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ;<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G4|"
execute "normal! \<C-v>ogep"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G2|"
execute "normal! VO"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G7|"
execute "normal! \<C-v>bHT["
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G4|"
execute "normal! gvoe"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G1|"
execute "normal! Vf)"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Space>d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G1|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2H-U"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G9|"
execute "normal! Vbg~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G3|"
execute "normal! vaw"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! t)\<CR>i[\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G7|"
execute "normal! gv+|"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! O\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G2|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! FbOOkgu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G4|"
execute "normal! v_H2{G2v\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G5|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ocnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G4|"
execute "normal! v2H"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3{o$ry"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G1|"
execute "normal! vFxi{"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! g?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G2|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2GoF)T'tex"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G4|"
execute "normal! ve2b"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! OWWCnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G3|"
execute "normal! v-j"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! {\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G8|"
execute "normal! \<C-v>_"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G6|"
execute "normal! \<C-v>WitE"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! $Rnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G10|"
execute "normal! v2^V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! D"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G6|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ^V{ab>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G1|"
execute "normal! v\<BS>y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G10|"
execute "normal! V2,"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! O3HY"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G5|"
execute "normal! vgj"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3\<Space>\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G10|"
execute "normal! \<C-v>2{"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2gkibaw\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G9|"
execute "normal! vwFb"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! a{\<C-v>\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G2|"
execute "normal! vOOcnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G1|"
execute "normal! v3ge<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G9|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! OgJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G10|"
execute "normal! gv)gNO"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! T[Rnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G1|"
execute "normal! gv|"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G5|"
execute "normal! gvWL\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G4|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Fx3_Snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G4|"
execute "normal! Vk\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G5|"
execute "normal! va(2h2E3G"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! g~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G5|"
execute "normal! gvt{2g_"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3w\<CR>X"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G5|"
execute "normal! v2,"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! o$F)x"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G9|"
execute "normal! v$t}tx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! %(gU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G2|"
execute "normal! V$o"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! x"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G7|"
execute "normal! \<C-v>o3H"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 6G7|"
execute "normal! v+2MFea[aW"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Ains\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G10|"
execute "normal! v2v2g_iw"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! g?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G9|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Od"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G1|"
execute "normal! vtx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ,\<C-v>j(<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G6|"
execute "normal! v3;2Wisas2b"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! <"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G5|"
execute "normal! v\<C-v>3lf}"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Ains\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G9|"
execute "normal! v3gjOO;gNg?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G10|"
execute "normal! v3{>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G3|"
execute "normal! vO\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G6|"
execute "normal! \<C-v>f]3l"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! asb\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G8|"
execute "normal! gvge"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! D"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G7|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Hh\<C-v>a'3-d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G2|"
execute "normal! vo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2$i(x"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G3|"
execute "normal! vH"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Owt}p"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G2|"
execute "normal! vgjV^y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G3|"
execute "normal! v3Eu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G2|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2+Y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G7|"
execute "normal! \<C-v>3Ea("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! P"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G1|"
execute "normal! v3Bg~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G4|"
execute "normal! Va\"i'_"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! +gU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 5G8|"
execute "normal! vgg"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3EFarz"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G7|"
execute "normal! VitB0\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G8|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! eO3ggp"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G10|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<BS>|3\<CR>g_a'~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G3|"
execute "normal! v\<BS>f'0kfa"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G4|"
execute "normal! v0"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Space>Cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G4|"
execute "normal! vOl"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! )a{Ogu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G7|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! oT Wg~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 3G2|"
execute "normal! \<C-v>as"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3\<Space>$jvry"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G9|"
execute "normal! v2W"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 0gU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G5|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! T 2vgegku"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G10|"
execute "normal! vF}O3B"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Rnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G9|"
execute "normal! v3E2j"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G9|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! O3)f{O3-Rnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G7|"
execute "normal! vOf}3j2{"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G7|"
execute "normal! vbT\"te"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! -OP"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G7|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! }iwgj3j\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G10|"
execute "normal! VoogN\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G1|"
execute "normal! vt}2Wy"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 6G4|"
execute "normal! vaw"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! OTo-Snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G6|"
execute "normal! \<C-v>bf'"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G6|"
execute "normal! gvG"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! i'X"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G8|"
execute "normal! v3L"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! a[E\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G3|"
execute "normal! vjF(("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! F}\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 1G4|"
execute "normal! gvFoTov("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G4|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! WSnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 1G8|"
execute "normal! gv$ab2v\<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Space>d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G2|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! fbgU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G7|"
execute "normal! gv3\<CR>f'}\<CR>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G1|"
execute "normal! gvF]"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! W2Gry"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G1|"
execute "normal! \<C-v>3%ap"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! i'3;tby"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G6|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3\<CR>W2LAins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G10|"
execute "normal! gv2vy"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G7|"
execute "normal! vOOg_3B2jD"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G3|"
execute "normal! gv\<BS>3$a(\<BS>3gjSnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G2|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Mi'FxAins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G5|"
execute "normal! gvtxtb"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Eg_rz"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G6|"
execute "normal! V2E3H"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gNy"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G10|"
execute "normal! \<C-v>t(gngg$OAins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G9|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! OiW|g~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G2|"
execute "normal! gvg_2L2eh"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! eAins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G10|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! F\"2gjg?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G1|"
execute "normal! V3ge"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! T foib3+u"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G7|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gk2%\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G8|"
execute "normal! v3Gb"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! v(toRnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G9|"
execute "normal! v3jaW|t)%"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! >"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G8|"
execute "normal! Vt)a{"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G3|"
execute "normal! Vt\"T)"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3_a{gk>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G9|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! )\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G10|"
execute "normal! v;vi{"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! O\<BS>Ains\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G6|"
execute "normal! vOaWE2v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G4|"
execute "normal! \<C-v>Fxab3ge"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! u"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G4|"
execute "normal! vlJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G7|"
execute "normal! gvgvV"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G1|"
execute "normal! gvisip>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G5|"
execute "normal! gvv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! {\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G5|"
execute "normal! \<C-v>,"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! T}>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G6|"
execute "normal! vo("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! _awgU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G1|"
execute "normal! \<C-v>FeHiwa("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G7|"
execute "normal! \<C-v>o2^vv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Wy"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G6|"
execute "normal! vt(F{X"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G5|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! k3{Msnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G5|"
execute "normal! V0Fx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ;P"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G3|"
execute "normal! v3ge"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G5|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2vd"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G5|"
execute "normal! vTeg_h|"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Ains\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G8|"
execute "normal! viW%"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 0D"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G8|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2,gU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G3|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gkoapgU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G5|"
execute "normal! vT]"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! kogg\<C-v>gU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G2|"
execute "normal! v3eX"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G1|"
execute "normal! v2egeCnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G6|"
execute "normal! vTo3HkRnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G10|"
execute "normal! Vto"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G7|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! teoD"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G6|"
execute "normal! v}2lgn3gj"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! MU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G6|"
execute "normal! \<C-v>gkRnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G7|"
execute "normal! VO"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G4|"
execute "normal! \<C-v>aw"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! f'>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G4|"
execute "normal! vawF'\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G9|"
execute "normal! \<C-v>,gN"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G6|"
execute "normal! gv\<C-v>i'M"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Fato~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G8|"
execute "normal! v2H"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! {b2gkd"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G1|"
execute "normal! \<C-v>atg?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 4G10|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! -3e3MOrz"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G7|"
execute "normal! v,"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 0snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G10|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Vt]y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G2|"
execute "normal! gvol"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! M3)Tx<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G3|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3}3H>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G10|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gj<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G2|"
execute "normal! vVo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gvu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G4|"
execute "normal! \<C-v>ge"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! OU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G10|"
execute "normal! v3gkabO^"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! it\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G8|"
execute "normal! VVFo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! abatRnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G2|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3B<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G8|"
execute "normal! Vis"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! o\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G7|"
execute "normal! gvF 2v3gkTe"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G6|"
execute "normal! v\<CR>-02v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! isRnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G4|"
execute "normal! v3L\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G2|"
execute "normal! gvF}\<Space>2H2WO\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G6|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ge3gg,3gj\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G1|"
execute "normal! vT'"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! OD"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 5G2|"
execute "normal! Vv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! $;g~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G3|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2{\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G1|"
execute "normal! vG("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! )$2jJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G5|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! vl%\<Space>Ains\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G3|"
execute "normal! vF]2h<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G4|"
execute "normal! \<C-v>3g_F}|"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 1vD"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G1|"
execute "normal! v2\<BS>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3Bi{cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G8|"
execute "normal! \<C-v>OG"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! >"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G5|"
execute "normal! vB2g_F]gN"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Iins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G6|"
execute "normal! vToT(2{Ogj"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Ains\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G2|"
execute "normal! viw"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! M2w%\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G2|"
execute "normal! v\<BS>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 1v3(2vX"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G9|"
execute "normal! Vh\<CR>t'3B\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G6|"
execute "normal! vT\"0"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G1|"
execute "normal! \<C-v>\<BS>3g_,asgg"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G1|"
execute "normal! V,"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! g?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G5|"
execute "normal! vabgv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 0cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G1|"
execute "normal! v}"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! oP"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G6|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! +gv{3lg~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G3|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! i{L3{ta1vgU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G4|"
execute "normal! VTx3loT "
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gvJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G6|"
execute "normal! gva'"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! g?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G3|"
execute "normal! v$|gvo0"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G10|"
execute "normal! gviwoja{^"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 6G9|"
execute "normal! Vf j"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! b2v0\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G5|"
execute "normal! vG"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gng?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G1|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<BS>u"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G9|"
execute "normal! voVFbOcnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G9|"
execute "normal! vO"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! )Rnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G9|"
execute "normal! vF'2ggiW"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G3|"
execute "normal! viWT)fbg~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 6G5|"
execute "normal! vOOO"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! }Snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G10|"
execute "normal! v3jF}oaw"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! p"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G5|"
execute "normal! v\<CR>F]"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! a[y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G4|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3%^2Hrx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G2|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<C-v>\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 2G8|"
execute "normal! v2w2l2$2gg"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! h~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G10|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! txibo;\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G9|"
execute "normal! gv3)gu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G5|"
execute "normal! \<C-v>3Bge-Ains\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 2G1|"
execute "normal! v)1v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G5|"
execute "normal! vgN"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G6|"
execute "normal! v2$$}g?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G6|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! To\<Space>\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G8|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 0O_\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G3|"
execute "normal! \<C-v>2v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Rnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G3|"
execute "normal! VH"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! T]aWgjIins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G1|"
execute "normal! gvo2j("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! H2}u"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G1|"
execute "normal! va\""
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G4|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! abge2MD"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G6|"
execute "normal! v3gejoy"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G2|"
execute "normal! \<C-v>_T\""
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G3|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! k\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G2|"
execute "normal! v3G"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! atgk1v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G1|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Ogesnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G8|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! isf}g~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G6|"
execute "normal! gvFb$gu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G10|"
execute "normal! v3ej"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G8|"
execute "normal! gv|"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! eOD"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G5|"
execute "normal! gv3^\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G2|"
execute "normal! \<C-v>i("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3j\<Space>Snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G10|"
execute "normal! v03$"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G5|"
execute "normal! vlU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G4|"
execute "normal! v2;"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gN|gvY"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G8|"
execute "normal! \<C-v>E\<C-v>ogk$"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G2|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! apl3$T d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G3|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3koi{2k3g_Rnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G9|"
execute "normal! gva[hG"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! P"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G4|"
execute "normal! v\<CR>aw\<BS>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! g~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G4|"
execute "normal! \<C-v>BH"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! p"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G8|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! iwF[y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G9|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! OgU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G4|"
execute "normal! V3h$"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G1|"
execute "normal! v2b\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 6G8|"
execute "normal! va\"l"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gNojJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G6|"
execute "normal! \<C-v>Lt f{"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gjIins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G10|"
execute "normal! vwgu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G3|"
execute "normal! V0VgeIins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G6|"
execute "normal! gv)\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G8|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! t}U"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G6|"
execute "normal! v3L"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Tb2lO\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G8|"
execute "normal! \<C-v>abi{"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gk\<C-v>>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 3G2|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! $vosnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G9|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2,3H\<Space>gk\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G1|"
execute "normal! gviW|1v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G8|"
execute "normal! gvE^Tx\<BS>,>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G4|"
execute "normal! v2%gkBL\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G10|"
execute "normal! v0gegN"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! vfo~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G2|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! OOB0gU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G9|"
execute "normal! vHaW"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Iins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 6G3|"
execute "normal! \<C-v>ogvG;Snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G5|"
execute "normal! VFbgN|2vSnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G7|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! F)abo1vP"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G10|"
execute "normal! V%t tx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G9|"
execute "normal! v^"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G2|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2gga\"gj2%\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G4|"
execute "normal! v2,"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! rz"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G8|"
execute "normal! gvf[2gkM"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Et(\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G9|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2w3$\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G7|"
execute "normal! gvOAins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G9|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! e2^Oo2}~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 1G1|"
execute "normal! gv3;w2{f)"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! i[D"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G1|"
execute "normal! Vf\""
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3W2-2v\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G4|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! aw2vY"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G5|"
execute "normal! vat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! jge2geg?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G1|"
execute "normal! V+)+gg3gk"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G1|"
execute "normal! v\<CR>gu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G8|"
execute "normal! VitEp"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G4|"
execute "normal! gv1voM"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gjd"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G4|"
execute "normal! vO"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! O<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G4|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! }gu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G7|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 0O\<C-v>Ains\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G3|"
execute "normal! vv3Bcnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G10|"
execute "normal! vfx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3gk3{T\"gu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G4|"
execute "normal! vWa'v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gvcnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G6|"
execute "normal! gvO+g_"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G3|"
execute "normal! gvg_"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G5|"
execute "normal! \<C-v>2$"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! i'gJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G10|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! G3b\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G10|"
execute "normal! v2\<Space>T}>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G2|"
execute "normal! vgeg_F'{fb"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G10|"
execute "normal! vgnMgU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G3|"
execute "normal! v3e"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! OO>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G9|"
execute "normal! v2G2W$(\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G10|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Ma{ib3hU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G8|"
execute "normal! vo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2ggY"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G10|"
execute "normal! \<C-v>(V\<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G9|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! i[HFagggu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G5|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! iwgg(G\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G1|"
execute "normal! gv\<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! g?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G5|"
execute "normal! gva[gk"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! U"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G10|"
execute "normal! vgN"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! {X"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G6|"
execute "normal! vT'o\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G2|"
execute "normal! v+a{o"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<CR>d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 4G1|"
execute "normal! v1v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Rnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G1|"
execute "normal! vapt(2e"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! J"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G7|"
execute "normal! v\<BS>2ge"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! $gu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G3|"
execute "normal! v%2k"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G8|"
execute "normal! v0,gggu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G5|"
execute "normal! v3eTx2%y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G3|"
execute "normal! vT)it$"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! $ORnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G10|"
execute "normal! VgvF("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G5|"
execute "normal! VT{"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ta>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G1|"
execute "normal! vojHb\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G9|"
execute "normal! vMp"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G4|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! a[3W2\<Space>X"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G7|"
execute "normal! v%2j3,WRnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G9|"
execute "normal! vf[2W2ge\<Space>o"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Rnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G2|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! vF(3}p"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G10|"
execute "normal! gvVo2;3gki'"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! J"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G2|"
execute "normal! Vl"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Oi'2bf[gu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G8|"
execute "normal! VLOawLOAins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G6|"
execute "normal! vOtaF(gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Eu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G3|"
execute "normal! vi'txF{BU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G1|"
execute "normal! vte"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! f p"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G3|"
execute "normal! vfe3+"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G10|"
execute "normal! vj0\<CR>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! )lP"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G2|"
execute "normal! \<C-v>)M"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! t WCnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G7|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! awB\<Space><"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G9|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! vf]\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G5|"
execute "normal! vgv_"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! U"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G2|"
execute "normal! vtoO"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ab%F]Iins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G2|"
execute "normal! va[t{)h"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! >"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G4|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ;Bv2+f{<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G6|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! o\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G4|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! |t cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G8|"
execute "normal! Vf(3E"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3gjCnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G8|"
execute "normal! gv|"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! %g~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G10|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! $F)\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G7|"
execute "normal! Vhgv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3-X"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G9|"
execute "normal! \<C-v>gkTb"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G3|"
execute "normal! v|2Waw"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! V3gjgJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G8|"
execute "normal! gvt[(W"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G3|"
execute "normal! vTxVovi{"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G10|"
execute "normal! vH2M"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! >"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 4G6|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2wg~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G8|"
execute "normal! vte\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G10|"
execute "normal! vfao"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G9|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! i\"f)t(u"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 2G8|"
execute "normal! v\<CR>_3w"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G8|"
execute "normal! vBapa\""
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G9|"
execute "normal! vO2w"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Iins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G1|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! O%gu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 1G10|"
execute "normal! v2\<BS>ogklg~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G5|"
execute "normal! v3}Ow\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G9|"
execute "normal! Veoa(t "
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! U"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G7|"
execute "normal! \<C-v>O3jgNgk"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2M\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G9|"
execute "normal! \<C-v>ea\"L+"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G1|"
execute "normal! gvgNO0-3WCnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G9|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3)U"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G1|"
execute "normal! V3+"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! %ofap"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G5|"
execute "normal! \<C-v>3wofai'gnp"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G7|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! B3;2^Iins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G5|"
execute "normal! v(b"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Rnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G4|"
execute "normal! vgN3G^t gn>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G9|"
execute "normal! \<C-v>2ht)"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! FeWSnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 2G8|"
execute "normal! vgg2MF(e"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! <"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G5|"
execute "normal! gv3gjiWv2hSnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G3|"
execute "normal! vF W0"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! OgeJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G7|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ;Snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G8|"
execute "normal! \<C-v>$"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! kf{i[~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G7|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3wop"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G1|"
execute "normal! v_gno\<Space><"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G10|"
execute "normal! vg_3l"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gg~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G7|"
execute "normal! \<C-v>W;|O3gjcnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G6|"
execute "normal! vG2lgN"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! O2\<Space>Ains\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G10|"
execute "normal! V\<Space>abu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G2|"
execute "normal! gvTaF'>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G4|"
execute "normal! v|02Mi(gU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G2|"
execute "normal! gvi(%OH"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G5|"
execute "normal! v3;Y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G3|"
execute "normal! vV"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G3|"
execute "normal! vgNa(gg"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G1|"
execute "normal! vGob2)2ge"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! X"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G5|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! jOx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G3|"
execute "normal! \<C-v>2E"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3,i{ogJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G3|"
execute "normal! vo2gg"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gv_\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G8|"
execute "normal! vT\""
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! g?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 5G10|"
execute "normal! v2MiW)EJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G5|"
execute "normal! v2veh\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G10|"
execute "normal! v2bk0U"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G5|"
execute "normal! vo;"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gvU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G8|"
execute "normal! gv}"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! aw_p"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G6|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ORnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G7|"
execute "normal! Vv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! HT[Y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G10|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3{g~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G6|"
execute "normal! v,"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G7|"
execute "normal! V)B)"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! atx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G7|"
execute "normal! v2gg{Txa{\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G2|"
execute "normal! vgglVGge\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G1|"
execute "normal! \<C-v>$"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G1|"
execute "normal! vF{vO3$a("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! rz"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G2|"
execute "normal! Vvb"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! o,3bry"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G9|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Fey"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G9|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! )P"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G1|"
execute "normal! V_b"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! T(HIins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G6|"
execute "normal! vTa|"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ou"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G9|"
execute "normal! Vj"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! abP"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G9|"
execute "normal! gv2_"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! P"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G2|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3\<CR>2\<CR>t'd"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G6|"
execute "normal! gve"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! -snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G5|"
execute "normal! v3b"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! a(Rnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G3|"
execute "normal! vvgNkF{\<Space>\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G4|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3w2Lu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G8|"
execute "normal! gv\<CR>Tx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! i'2kx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 1G1|"
execute "normal! gv2\<Space>3bj\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G10|"
execute "normal! gvOT]F}"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! g?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 3G4|"
execute "normal! vgv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! >"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G4|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Hoaw\<Space>cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G7|"
execute "normal! gvg_"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! O3\<BS>1vY"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G2|"
execute "normal! gvg_vp"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G5|"
execute "normal! vFo2gk"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G1|"
execute "normal! gv3\<CR>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2$a[F(\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G6|"
execute "normal! gvgNgk\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G5|"
execute "normal! gvEl~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G7|"
execute "normal! gv$"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Rnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G6|"
execute "normal! vitOo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! k\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G6|"
execute "normal! vETbo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2_3}p"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G3|"
execute "normal! \<C-v>;3e|"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! od"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 2G9|"
execute "normal! gviw<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G8|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 0\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G9|"
execute "normal! gvawGi{3B2v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! rx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G1|"
execute "normal! Vf \<CR>(txy"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G6|"
execute "normal! vi{)"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! f]y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G2|"
execute "normal! \<C-v>gkgu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 1G5|"
execute "normal! vgnTxD"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G4|"
execute "normal! v\<BS>3\<BS>t}2\<BS>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Iins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G6|"
execute "normal! vBT'oi\""
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! x"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G2|"
execute "normal! \<C-v>o"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! of\"~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G8|"
execute "normal! \<C-v>f{(\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G9|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! $ipof\"g_g?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G10|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! f]HgN2g_X"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G10|"
execute "normal! Vf F]"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G9|"
execute "normal! vV2}"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! lsnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G6|"
execute "normal! gvoTofev"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Rnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G6|"
execute "normal! Vi\""
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G3|"
execute "normal! \<C-v>f'%"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G5|"
execute "normal! \<C-v>ap$_3Ljx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G10|"
execute "normal! v3EFaE;"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gk\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G9|"
execute "normal! gvab$OFb"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2E\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G9|"
execute "normal! gvB3MFa"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G7|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ocnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G10|"
execute "normal! \<C-v>t'"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! bF[\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G1|"
execute "normal! vas"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! g~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G1|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! VF))\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G8|"
execute "normal! v3j3h2v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! U"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G9|"
execute "normal! vgN"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! )t]rz"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G10|"
execute "normal! gv{2\<BS>F]\<C-v>^"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G9|"
execute "normal! gv2Egn2GOw"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G5|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! bF D"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G4|"
execute "normal! vgg,\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G4|"
execute "normal! V2+Eg~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G10|"
execute "normal! gvf{"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ;o3lf \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G10|"
execute "normal! gvT\"3\<CR>oX"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G8|"
execute "normal! v)"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! t\"\<C-v>\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G8|"
execute "normal! vgvo+g?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G6|"
execute "normal! \<C-v>o"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! awWg?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G7|"
execute "normal! VasFe"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gvgv3wX"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G7|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! wd"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G8|"
execute "normal! v("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! <"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G8|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! $\<BS>gU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G3|"
execute "normal! v_"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! fxV;snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G8|"
execute "normal! vas3jg_\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G8|"
execute "normal! \<C-v>3w"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! P"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 3G7|"
execute "normal! \<C-v>g_"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G3|"
execute "normal! vT'3Hi(OW\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 3G4|"
execute "normal! gvT("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2w}2\<Space>gkRnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G6|"
execute "normal! gv3-t("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ^gU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G10|"
execute "normal! gviw2j"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G2|"
execute "normal! vOap3h3\<BS>2_y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G5|"
execute "normal! vgeH"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! VT'2j\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G4|"
execute "normal! vBg_k"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! oIins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G7|"
execute "normal! gva(3\<Space>2H"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! t)|\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G9|"
execute "normal! gv3+tb3-\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G7|"
execute "normal! \<C-v>T{T[\<C-v>2Mcnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G7|"
execute "normal! gv2j"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! GCnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G10|"
execute "normal! gvfo3ggo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! X"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G10|"
execute "normal! vha["
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! tb^3%Iins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G4|"
execute "normal! v3_1vkSnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 3G6|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! T]x"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G3|"
execute "normal! v2l"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2gjoaWd"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G4|"
execute "normal! \<C-v>O"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ip-bBgu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G8|"
execute "normal! \<C-v>gjT $2+"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Rnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G1|"
execute "normal! \<C-v>^"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! it|tb2vy"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G4|"
execute "normal! vO"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<CR>Fa^U"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G9|"
execute "normal! vFotb2$"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G4|"
execute "normal! vo-gg"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G5|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gg,3HD"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G7|"
execute "normal! v\<Space>%"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3_3)T]gJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G2|"
execute "normal! vkgg"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! oWg~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G5|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2+X"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G3|"
execute "normal! v\<C-v>3%i{"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Vi(Y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G9|"
execute "normal! vgN3k+i'"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! aWY"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G3|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3gktxggggU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G4|"
execute "normal! \<C-v>i{gn"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Ains\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G6|"
execute "normal! Vt]2ge"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<C-v>P"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G9|"
execute "normal! VkRnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G6|"
execute "normal! VibgU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G2|"
execute "normal! Vv2l"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! J"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G1|"
execute "normal! vB"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ,bbIins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G4|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! OOO3\<BS>\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G3|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ,Ogv\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G2|"
execute "normal! v2+gjCnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 5G4|"
execute "normal! vWRnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G9|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2B\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G3|"
execute "normal! vF(X"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G10|"
execute "normal! VTa2ge"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! E\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G7|"
execute "normal! \<C-v>3w"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! |x"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G4|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2geo2kiw|\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G3|"
execute "normal! \<C-v>|$gg~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G10|"
execute "normal! Vfbgnx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G10|"
execute "normal! v2(%i[gg3jrx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G8|"
execute "normal! \<C-v>o_fx3("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G6|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! o|03\<BS>\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G4|"
execute "normal! vi[f 2vTo$\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G4|"
execute "normal! gv2v3lOl"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G8|"
execute "normal! V,"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G2|"
execute "normal! vgN1v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! fe3;\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G6|"
execute "normal! V)F{2\<CR>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! as3Lcnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G2|"
execute "normal! V)2("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3\<BS>Ogg\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G10|"
execute "normal! gva["
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G8|"
execute "normal! gv(\<Space>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! a{gJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G2|"
execute "normal! v3geFo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Ocnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G6|"
execute "normal! \<C-v>("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ,gJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 6G4|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2^gg\<BS>i\"eg~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G5|"
execute "normal! v(egu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G1|"
execute "normal! v02v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! $a(\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G9|"
execute "normal! vT)2;W"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Mox"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G8|"
execute "normal! vfo_"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! <"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G4|"
execute "normal! vfx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! x"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G2|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gvF(t[apgU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G7|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! oIins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G4|"
execute "normal! ve3wWgj"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G4|"
execute "normal! gv%ea{fa3%"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! <"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G7|"
execute "normal! vLTx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gelV\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G5|"
execute "normal! vHgU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G6|"
execute "normal! vf("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! fb3ggbY"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G3|"
execute "normal! vge"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! a\"LHD"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G2|"
execute "normal! vj"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G5|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! t ;0Elu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G1|"
execute "normal! \<C-v>ha["
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Ains\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G2|"
execute "normal! va{"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ;y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G1|"
execute "normal! v3Eg~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G10|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! a{OCnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G9|"
execute "normal! vgv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! o\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G4|"
execute "normal! \<C-v>3j3\<Space>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! {Rnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 4G3|"
execute "normal! vgn"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gvgU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G4|"
execute "normal! v3lT]ap"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3L\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G4|"
execute "normal! v3%Fx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! OgngnD"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G5|"
execute "normal! vOo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! o\<Space>fog~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G9|"
execute "normal! Vfe3M"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3-T[\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G3|"
execute "normal! vt)2e2L|"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! D"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G2|"
execute "normal! V3}3+T}ithrx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G4|"
execute "normal! Vi{\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G6|"
execute "normal! \<C-v>2g_"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Teo%x"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G2|"
execute "normal! Vlo3$"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! t\"3\<BS>gJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G1|"
execute "normal! gv1vM3{"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3(>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G9|"
execute "normal! \<C-v>foM"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2v2{gU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 4G5|"
execute "normal! vBiW\<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G5|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! to%Foiw2GSnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G9|"
execute "normal! vaw2H\<BS>o"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 3G9|"
execute "normal! V2\<Space>Ains\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G3|"
execute "normal! \<C-v>b2-Iins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G1|"
execute "normal! v3HoBx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G8|"
execute "normal! vgvf'03gjG"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G7|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ap}oFa\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G10|"
execute "normal! gvO"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! }U"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G8|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! }+2gkt\"p"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G5|"
execute "normal! vt(3,OSnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G9|"
execute "normal! \<C-v>gnF]}"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3^T]J"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G10|"
execute "normal! v3H|"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! i')gu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 1G9|"
execute "normal! \<C-v>t\"F}a{o"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! _Ains\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 1G6|"
execute "normal! \<C-v>ow+gNJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G10|"
execute "normal! v02(OM"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 0cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G9|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! o>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G1|"
execute "normal! v2,gN"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! T\"U"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G1|"
execute "normal! Va("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G3|"
execute "normal! vO"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3gg\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 3G8|"
execute "normal! \<C-v>3lo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Iins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G6|"
execute "normal! \<C-v>b"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3;2%TeP"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G9|"
execute "normal! \<C-v>v3};"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! bcnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G5|"
execute "normal! gvF(h("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G6|"
execute "normal! VwoT[Ains\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 2G10|"
execute "normal! gv3g_T'2l3ge"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! g_\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G10|"
execute "normal! \<C-v>3ge2h"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G3|"
execute "normal! v2vgegvv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 1v<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G9|"
execute "normal! vG0P"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G3|"
execute "normal! gvoged"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G4|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gN3ggOAins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G3|"
execute "normal! gvt\"-2%jy"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G4|"
execute "normal! VwgN"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 5G7|"
execute "normal! vbab2}%"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G8|"
execute "normal! va'"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! $\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 1G5|"
execute "normal! \<C-v>ToF)-3w"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G1|"
execute "normal! v-"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G9|"
execute "normal! v2\<BS>1v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! i{wx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G10|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Tep"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G10|"
execute "normal! \<C-v>2Bfo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! -D"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G5|"
execute "normal! gv2v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2vGgNp"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 6G4|"
execute "normal! gv3gk"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G5|"
execute "normal! v)gvx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G8|"
execute "normal! voFegn3\<CR>~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G9|"
execute "normal! \<C-v>Fb2(ip2v\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G8|"
execute "normal! gv^"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! g_\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G5|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ^i(2g_2b-rz"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G2|"
execute "normal! v;"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G7|"
execute "normal! v%it"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3$b\<BS>d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G6|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 0Oef Y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G3|"
execute "normal! vf]2,Osnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G5|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 0+gv;teRnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G2|"
execute "normal! v2gj"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gjAins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G3|"
execute "normal! gvl"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! i{Og~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G5|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! |gU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G9|"
execute "normal! vF{"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ,Rnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G10|"
execute "normal! gviw"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! tb3M<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G8|"
execute "normal! \<C-v>0u"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G3|"
execute "normal! V1v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3b(,\<C-v>\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G4|"
execute "normal! \<C-v>;"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ibMVu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 6G2|"
execute "normal! \<C-v>2^a[H2lY"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G4|"
execute "normal! \<C-v>L3L+3kD"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G4|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3$}P"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G5|"
execute "normal! gvi["
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! a[2\<CR>d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G2|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3\<Space>\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G4|"
execute "normal! V_Te\<BS>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! FaD"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G1|"
execute "normal! v3)"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<C-v>gegjJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G8|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 1v3%y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G4|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Og~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G4|"
execute "normal! \<C-v>gj3j\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G10|"
execute "normal! vgjaWV2}rx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 5G5|"
execute "normal! v3-a("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! g_Ht\"snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 3G6|"
execute "normal! gvWaw"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G2|"
execute "normal! VfbGT]"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G3|"
execute "normal! va[H"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ^\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G2|"
execute "normal! v+T'"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! u"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G8|"
execute "normal! v2_3l2j)"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! g~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G8|"
execute "normal! vw"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! iWOf)i[~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G5|"
execute "normal! VO"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Space>gU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G8|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Space>3M\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G3|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! i(}<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G6|"
execute "normal! \<C-v>-U"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G2|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<C-v>k2^\<C-v>g?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 6G2|"
execute "normal! \<C-v>f]gNa'ogu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G5|"
execute "normal! vOo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! o2%M\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 2G5|"
execute "normal! gvF)0f\"v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G9|"
execute "normal! gvve\<CR>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G3|"
execute "normal! gvL3,3M"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! p"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G10|"
execute "normal! \<C-v>2k3wteU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G10|"
execute "normal! \<C-v>2\<Space>3%3eHgu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G7|"
execute "normal! vv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! fe\<C-v>{ocnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G8|"
execute "normal! vtagU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G9|"
execute "normal! \<C-v>lo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! _Iins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G2|"
execute "normal! \<C-v>o^"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G10|"
execute "normal! v$T]2gggv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G8|"
execute "normal! v_3_M)"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! T[x"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G3|"
execute "normal! vt "
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2v\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G8|"
execute "normal! gva{"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! >"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G7|"
execute "normal! vi[F\"T'"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3\<Space>fxU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G7|"
execute "normal! gv2l^"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Ains\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G1|"
execute "normal! vGWgkAins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G2|"
execute "normal! v1v2lOu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G1|"
execute "normal! vh"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<C-v>>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G10|"
execute "normal! V3b"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! apgnaWabgJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G1|"
execute "normal! vEg?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G6|"
execute "normal! \<C-v>2ggO"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ggIins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G7|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! eSnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G2|"
execute "normal! gv}"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! FeVi[2,>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 4G3|"
execute "normal! vo<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G9|"
execute "normal! VTo2w"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G1|"
execute "normal! vfoVa'2eG"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! P"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G4|"
execute "normal! v2LX"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G2|"
execute "normal! vito"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G3|"
execute "normal! Vf[i(1v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ry"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G3|"
execute "normal! vhosnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G5|"
execute "normal! \<C-v>2Eis2gj"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G7|"
execute "normal! \<C-v>2^"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gj|\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G4|"
execute "normal! gv2g_a(Fa"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ef'J"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G5|"
execute "normal! gv;F}x"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G6|"
execute "normal! vo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Rnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G7|"
execute "normal! v2;"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! +2EFatbgU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G2|"
execute "normal! \<C-v>2+gjf O"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! f U"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G4|"
execute "normal! vapb"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! g_%g?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G4|"
execute "normal! \<C-v>g_p"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G7|"
execute "normal! \<C-v>2gki(X"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G9|"
execute "normal! vgkaW"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! P"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G7|"
execute "normal! gv("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! oO\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G4|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! O\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G7|"
execute "normal! \<C-v>iW3{"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2WJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G8|"
execute "normal! gvW3\<Space>Oh"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! fbJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G2|"
execute "normal! VGP"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G9|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gjT)Cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G10|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! hIins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G7|"
execute "normal! \<C-v>f WFo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G10|"
execute "normal! V%ge"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! T)3$>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 3G9|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! )vtbu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G7|"
execute "normal! gv2vcnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G1|"
execute "normal! \<C-v>a\"~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G10|"
execute "normal! v3gkit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! O\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G6|"
execute "normal! vO+bgv2{~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G2|"
execute "normal! VW3E"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ,snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G5|"
execute "normal! v2,"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! l\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G10|"
execute "normal! v2wgu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G2|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Space>3g_Snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G3|"
execute "normal! v||"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2-Ains\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G4|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! j\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G6|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2gjTagJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G3|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Egj\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G9|"
execute "normal! v2v2b"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! O3\<CR>Cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G7|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! |ww\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G2|"
execute "normal! gvoo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gn>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G6|"
execute "normal! vt]"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2lX"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G2|"
execute "normal! \<C-v>|gj0f]<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G9|"
execute "normal! vB"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G8|"
execute "normal! v|"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ab^d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 5G8|"
execute "normal! vW"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! u"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G10|"
execute "normal! VoL2G_"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2;<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G1|"
execute "normal! vib3L"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G7|"
execute "normal! gv0(2LV\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G7|"
execute "normal! va\"F}"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ap>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G6|"
execute "normal! gvo)Tef]snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G3|"
execute "normal! V3+hgnx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G6|"
execute "normal! gvG"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! fxY"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G2|"
execute "normal! vfxoF Few~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G10|"
execute "normal! gvO"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! $aptagu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G1|"
execute "normal! v2B"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Iins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G3|"
execute "normal! vf)iW"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G1|"
execute "normal! \<C-v>i("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Ta1v2bcnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G3|"
execute "normal! gvl"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! g~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G6|"
execute "normal! gvG2vgU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G7|"
execute "normal! v3g_a{gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2{>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G3|"
execute "normal! \<C-v>b2gj2\<Space>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ly"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G3|"
execute "normal! \<C-v>VgN%WWY"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G9|"
execute "normal! gvTav(oTe"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G4|"
execute "normal! va\"fewMp"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G2|"
execute "normal! gv\<BS>1v\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G10|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3EiWAins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G7|"
execute "normal! V2}"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G8|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3k3w;u"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G8|"
execute "normal! vgeOb"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! {1v<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 3G3|"
execute "normal! v3e2v~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 5G10|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! M2g_fx+3)>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G3|"
execute "normal! \<C-v>%"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! rz"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G3|"
execute "normal! V2vTbJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G1|"
execute "normal! gvf(fogj"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! >"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 6G2|"
execute "normal! V%g~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G2|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ocnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G2|"
execute "normal! gv_3;)Wsnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G2|"
execute "normal! \<C-v>txi'3%g_"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 1vJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G5|"
execute "normal! gv3b\<C-v>Rnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G8|"
execute "normal! vgeipab"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! )vgU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G7|"
execute "normal! vTxGF[3$X"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G1|"
execute "normal! gv3M"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3gk3_atCnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G4|"
execute "normal! Vo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! VJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G6|"
execute "normal! v)3Wogn$"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ry"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 4G9|"
execute "normal! v+"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! jo2}3LU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 3G1|"
execute "normal! v1vgeO~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 5G10|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! E|e\<BS>Y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G8|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gj<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G6|"
execute "normal! \<C-v>o\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G5|"
execute "normal! gvibf[gv\<BS>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G4|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ^F(2W)3h>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G1|"
execute "normal! v$"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G6|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2,~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G9|"
execute "normal! gva["
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! TeT ofb\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G8|"
execute "normal! Va{;"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! t 2;Tox"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G8|"
execute "normal! v3l~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G4|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3%Od"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G10|"
execute "normal! vogU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G1|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! B)H^jRnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G6|"
execute "normal! gv2W2,g_"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G2|"
execute "normal! v2$0Cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G10|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! |$\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G8|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! i[a{1vT}gU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G5|"
execute "normal! vF[2Gt("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G8|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 0fbt\"\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 5G1|"
execute "normal! gvo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2\<Space>3ge2l\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G6|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! GTo\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G5|"
execute "normal! v2vF'i["
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! f'\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G5|"
execute "normal! vO\<Space>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! op"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G1|"
execute "normal! vgN3,T("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! u"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G7|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3gjgu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G4|"
execute "normal! v\<BS>gvO"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Oju"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G5|"
execute "normal! vgv|"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! $cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G6|"
execute "normal! V2;"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! a(3)isgU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G7|"
execute "normal! \<C-v>absnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G8|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3MgU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G6|"
execute "normal! vGob2^"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G8|"
execute "normal! \<C-v>t'fxL"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! M)p"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G7|"
execute "normal! gvaWgv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! asX"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G2|"
execute "normal! VtaM%"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! geu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G5|"
execute "normal! vge"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! a\",X"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G8|"
execute "normal! \<C-v>3%2\<BS>\<CR>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! f[gn\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G4|"
execute "normal! V2v2ge\<C-v>OP"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 4G4|"
execute "normal! vito"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! J"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G6|"
execute "normal! v2-"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G10|"
execute "normal! gv(ta"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! t bhsnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G8|"
execute "normal! v_gJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G7|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! |3Bb2ged"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G5|"
execute "normal! gvawl$T}"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! <"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G6|"
execute "normal! va[Snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 5G10|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Too3geL_\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G5|"
execute "normal! \<C-v>i'_"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<C-v>3lU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G6|"
execute "normal! v2jEgegg<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G8|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3)2HHd"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G7|"
execute "normal! \<C-v>a'd"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G10|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! (p"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G9|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! f)l2;D"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 3G6|"
execute "normal! vT[Snew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G4|"
execute "normal! vH\<BS>2vf[gk"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G2|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2ge3hrx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G5|"
execute "normal! \<C-v>Hi{"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2\<BS>F{U"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 3G3|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! op"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G2|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! +a\"fx~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G7|"
execute "normal! vgnoTo"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Rnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G4|"
execute "normal! vEgeIins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G6|"
execute "normal! VgN)"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! T}|\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G5|"
execute "normal! vTbggkf(wP"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G3|"
execute "normal! Vf)"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G2|"
execute "normal! v3)"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3;BIins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G7|"
execute "normal! vW"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! t(>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G1|"
execute "normal! v2_\<CR>Iins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G9|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! oT 2BgnF{d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G3|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! T\";oT)3LgU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G6|"
execute "normal! \<C-v>3;Od"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G1|"
execute "normal! \<C-v>f["
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2^2v2gggegU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 4G10|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gnIins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 4G10|"
execute "normal! VOD"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G8|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gv2BOJ"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G7|"
execute "normal! v2L0OAins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G3|"
execute "normal! \<C-v>o"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Fe3_y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G8|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! txx"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G6|"
execute "normal! v3M)e2(d"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G1|"
execute "normal! gvfb"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 2vGTa$Rnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G6|"
execute "normal! vfbgkO\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G5|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 0Cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G1|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! )T(3L^Iins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 3G1|"
execute "normal! vH3W"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! x"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G10|"
execute "normal! v2bTb)Iins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G8|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! F{3+0t'v\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 6G9|"
execute "normal! v^T["
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ,geg~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G2|"
execute "normal! Vl"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! o{f}y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G2|"
execute "normal! \<C-v>03;P"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G4|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gjas\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G5|"
execute "normal! v3-j3+2(gU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G6|"
execute "normal! v+y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 2G4|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3-OIins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G8|"
execute "normal! vLF)gu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 1G4|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! i{2+3j2^J"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 5G8|"
execute "normal! \<C-v>t)2vMRnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G4|"
execute "normal! gvt{3_3}~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G2|"
execute "normal! \<C-v>E1v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Rnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G4|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! BOgvWFx\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G9|"
execute "normal! v"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Wgesnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 3G9|"
execute "normal! \<C-v>OT[\<BS>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 1vry"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 1G9|"
execute "normal! vVf}-F("
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 0\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
one two
three


four five six seven
eight
.
execute "normal! 4G2|"
execute "normal! v)ab\<CR>EP"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 2G1|"
execute "normal! VO2ggO"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ;O\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 2G6|"
execute "normal! \<C-v>F \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G1|"
execute "normal! gv\<Space>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! g?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G3|"
execute "normal! vliWF)+\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 4G2|"
execute "normal! \<C-v>3_"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ^Iins\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G6|"
execute "normal! \<C-v>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gnO2_gU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G3|"
execute "normal! V"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3\<CR>_P"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G6|"
execute "normal! V$2G"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! 3j;~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 3G1|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gvCnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G8|"
execute "normal! vggwM>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G8|"
execute "normal! Vw2HaWtb"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! gu"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 6G9|"
execute "normal! vg_"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! isgU"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 6G9|"
execute "normal! gv3%,\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G7|"
execute "normal! VF{B"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! O(y"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 1G5|"
execute "normal! V2W-3W"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! ohCnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G9|"
execute "normal! gvteB"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 6G1|"
execute "normal! v0Lgj"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 5G1|"
execute "normal! gv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! \<Space>oW\<C-v>Cnew\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
one two
three


four five six seven
eight
.
execute "normal! 2G9|"
execute "normal! vkv"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! Lw\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
tab	here	and
日本語 text ünï
x

a b c d e f g
end
.
execute "normal! 1G1|"
execute "normal! vgvkgN"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! {\<BS>g?"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
delta epsilon
zeta

eta theta iota
kappa lambda
mu nu xi
.
execute "normal! 7G2|"
execute "normal! VTo2%"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! p"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=exclusive
append
one two
three


four five six seven
eight
.
execute "normal! 4G9|"
execute "normal! v3-g~"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=old
append
foo(bar, baz) + qux[1]
  if (a && b) {
    call("x y", 'z');
  }

last line
.
execute "normal! 3G2|"
execute "normal! v3\<CR>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
execute "normal! f \<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) visualmode() string(getreg('"')) string(getpos("'<")[1:2]) string(getpos("'>")[1:2])
echo string(getline(1, "$"))
