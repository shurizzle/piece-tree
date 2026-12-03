set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! va\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! \<C-v>Fa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>a("
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! \<C-v>|"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! vgj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>tx;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! v3h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! v+"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! Va\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>Fa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! ve"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! Vas"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! Vj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! Ve;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! v0"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! Vt "
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! Vi\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! Viw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>-"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! \<C-v>B"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! v$"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! v("
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! \<C-v>fa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! v$b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! V+"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! vh"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! v0"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! \<C-v>Ta"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! v|"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! V2w"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! vB"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! vis"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! v$"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! VG"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! vFa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>^"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>j"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! Vh"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! Va("
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! v%"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! v)"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! VFa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! v$h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! \<C-v>|"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! vw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! v}"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! V2w"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>|"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! V+"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! V3h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>B"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>G"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! vb"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! \<C-v>-"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! \<C-v>as"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>is"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! v2w"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! ve"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! vl"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! vta"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! Vip"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! Va\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! ViW"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! vi\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! v3l"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>fa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! vb"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! vg_"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! Ve;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! vW"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! \<C-v>+"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! vFa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! v3l"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! vgk"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! v3l"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! \<C-v>fa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! v0"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! \<C-v>B"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! vge"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! Vfa;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! v|"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>0"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! v$b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! Vi\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! vk"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! vip"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! VE"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>$b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! vgg"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! v2e"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! v2e"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! vtx;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>gg"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! vgj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! Vfa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! v}"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! \<C-v>e;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! V^"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! va\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! VB"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! V2w"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! \<C-v>{"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! v0"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! vfa,"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! Vgg"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! \<C-v>is"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! \<C-v>iw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! \<C-v>0"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! vip"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>%"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! vfa;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>3h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! vgj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! vfa;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! Vg_"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! VTa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! \<C-v>ip"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! vaw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! v$b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! Vt "
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! ve"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! Vta"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! Ve;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! va("
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! Vt "
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! vaw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! vw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! vtx;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! V%"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! vFa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! Vtx;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! \<C-v>iw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! \<C-v>$h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! vg_"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! Vgk"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>l"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! \<C-v>i\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! Ve"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! Vg_"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! Vip"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! vE"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! v$h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! \<C-v>}"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! Vi("
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! \<C-v>gk"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! v0"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! Vgj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! V|"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! vl"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! \<C-v>is"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! V{"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! \<C-v>is"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! v|"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! vFa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! vG"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! \<C-v>b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! \<C-v>{"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! V2w"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>fa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! \<C-v>k"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! \<C-v>ge"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! vge"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! v2e"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! V+"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! vta"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! VW"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! v+"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! V("
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! v2w"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! ve;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! VW"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! \<C-v>t "
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>2w"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! \<C-v>fa;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! V)"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! Vis"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! V|"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! Vh"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! \<C-v>as"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! VTa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! V3l"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! V{"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! Vfa,"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>e"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! \<C-v>%"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! viW"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! vE"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! v+"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! vis"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! vfa,"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! vk"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! vFa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! \<C-v>W"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! vf "
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>+"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! Vj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! V%"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! Vl"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! Ve"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! vW"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! VE"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! v|"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! Ve"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! V2w"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! Vaw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! V}"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>gj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! Vaw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! v)"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! va("
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! vj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! \<C-v>-"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>%"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>gk"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! Vfa;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! Vf "
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>3h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! vtx;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! ve"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>Ta"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! V3l"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! Vgg"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! v0"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>2e"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! vfa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! v$"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! v$"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! \<C-v>G"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! Vh"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! V2e"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! \<C-v>a("
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>|"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! \<C-v>}"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! Va("
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! \<C-v>f "
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! vg_"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! \<C-v>b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! Vj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! Vas"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! va("
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! V$h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! Viw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! vk"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! Vaw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! V{"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! Vgk"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! \<C-v>l"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! \<C-v>i("
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! Ve;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! Va("
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>|"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! Vf "
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! Ve;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! Vw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! vaw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! vfa;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! V}"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! Vfa;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! vfa;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! \<C-v>ge"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>aw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! vge"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! Vis"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! \<C-v>i\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! ViW"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! vG"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! \<C-v>fa;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! \<C-v>j"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! vi("
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! vj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! ve"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! Vip"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! \<C-v>0"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>is"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! v{"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! \<C-v>i\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! v+"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! VE"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! Viw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! \<C-v>2e"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! vi("
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! vTa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>}"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! V$"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! va("
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>%"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! \<C-v>l"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! Vw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! \<C-v>aw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! v|"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! Ve;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! v)"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! V2e"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! va\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! \<C-v>W"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! Vas"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! v3l"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! Vi\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! Vl"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! Vgg"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>ta"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! Vge"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! v$h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! vW"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>i\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! V$b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! vE"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! \<C-v>ip"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! Vfa;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>a\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! vg_"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! vip"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>Fa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! \<C-v>g_"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! vge"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! V|"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! \<C-v>iw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! Vl"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! \<C-v>3l"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! vgk"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! v2e"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! Vt "
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! vb"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! vf "
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! v^"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! \<C-v>t "
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>j"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! \<C-v>3h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>iw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! \<C-v>+"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! vaw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! vaw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! Vg_"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! vfa,"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! V2e"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! v|"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! vw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! \<C-v>ge"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! v^"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! v3l"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! vis"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>3l"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! vb"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! \<C-v>2w"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>("
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! ve"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! va\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! ve;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! \<C-v>g_"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! Vh"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! \<C-v>fa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! \<C-v>gj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! \<C-v>is"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! vfa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! Vb"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! V2e"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! V0"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! \<C-v>e"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! Vgg"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! \<C-v>is"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>E"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! v-"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! v)"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! va\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! V{"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! vis"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! v{"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! Vge"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! Vb"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! Vaw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! Vas"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! v("
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! ViW"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! VW"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>g_"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! Viw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! vi\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! Vgg"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! vfa;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>-"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>Ta"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>+"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>as"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>$b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>iw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! Vi\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>f "
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! \<C-v>fa,"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! v^"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! VB"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! vt "
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! v2e"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! \<C-v>$b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! \<C-v>a\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! \<C-v>^"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>ta"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! VW"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! Vgj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>0"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>W"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>("
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! V3h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! vj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! vfa;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! Vgj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! vE"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! VG"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! \<C-v>B"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>$b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! V^"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! \<C-v>t "
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! Vge"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! VFa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! v$h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! \<C-v>i("
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>g_"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! Viw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! vtx;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>ip"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! vh"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! Vis"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! \<C-v>E"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>|"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! v}"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! vaw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! VFa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! VB"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! Vgj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! Vfa;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! Vi\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! \<C-v>gk"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! V{"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! V-"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! V3h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>B"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! VE"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! V}"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! V+"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! v$b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>fa;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! Vg_"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! Vgj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! Vfa,"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! Vk"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! vas"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! VG"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! Vaw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>e;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! V+"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! v("
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! Vi("
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! V{"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! viW"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! Vge"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! vf "
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! Vfa,"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! Vh"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! \<C-v>-"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! v0"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! vas"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! Viw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! va("
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! vTa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! \<C-v>2e"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! Vge"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! vis"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! V+"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! V$"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! vfa;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! vi\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! Vj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! \<C-v>aw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! \<C-v>i("
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! Vas"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! V}"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>fa,"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>gj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! vge"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>g_"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! vfa;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! v)"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! \<C-v>fa,"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! vt "
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>t "
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! Vl"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! Vg_"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! vge"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! Vf "
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! V("
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! V{"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! VW"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! va\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! V0"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! Vfa,"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! \<C-v>aw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! vfa,"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! va("
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! Vas"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>is"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! VE"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! Vl"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! \<C-v>$"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! viW"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! vj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! v$"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>^"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! V)"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! v|"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! v("
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! vgj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! \<C-v>3h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! vFa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! Vw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! vgj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! vl"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! V2w"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! \<C-v>^"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>tx;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! \<C-v>$b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! V3h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>t "
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! vk"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! V2w"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! V^"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! VB"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! va\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! Vis"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! vl"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! Vh"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! Viw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>$"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! vta"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>-"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! Vt "
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! vFa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! v+"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! \<C-v>as"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! vTa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! va\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! Vl"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! V2w"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! vFa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! v$b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! vk"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! v^"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! \<C-v>h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! \<C-v>a("
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! vis"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! VFa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! v$b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! Vk"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! \<C-v>B"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! vk"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! \<C-v>l"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! Ve"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! V2e"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! V-"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>g_"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! \<C-v>$h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>w"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! Vfa,"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>fa,"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! Vi\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! viW"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>Ta"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! v%"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! vt "
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! V{"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>$b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! Vj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! Va\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! V-"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! vB"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! V^"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! V%"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>+"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! V$h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! vta"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! v-"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! Vi\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! \<C-v>f "
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>gk"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! vas"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! Vk"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>as"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! vb"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! Va\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! vt "
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! viw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! v$b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! \<C-v>f "
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! v$"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! vfa,"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! Vfa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>fa,"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! vb"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! \<C-v>("
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! \<C-v>f "
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! \<C-v>b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! vg_"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! Vge"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! Vt "
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! \<C-v>$h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! \<C-v>2w"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>aw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! Vfa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! vW"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! vfa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! v$"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! vi\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! Vt "
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>t "
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! V2w"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! \<C-v>Fa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! vTa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! \<C-v>aw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! \<C-v>tx;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! vw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! v3h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! Vw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! \<C-v>gg"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! v("
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! V-"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! vfa,"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! \<C-v>{"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! V|"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! Vis"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! VG"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! vi("
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! V3h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! vgg"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! v+"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! V("
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! \<C-v>as"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! \<C-v>+"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! v)"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! Vi("
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! \<C-v>i\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! V}"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! \<C-v>}"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! vg_"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! V|"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! Va\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! \<C-v>Ta"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! \<C-v>as"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! Vl"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! va("
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! va\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>3l"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! vG"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! vl"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! \<C-v>b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! \<C-v>B"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! vfa,"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! vG"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>aw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! vG"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! v$b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! \<C-v>E"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! Vip"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! VFa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>2w"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! ve;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! Vge"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! Vfa,"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! vi("
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! V{"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! vTa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! \<C-v>gg"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! \<C-v>gg"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! \<C-v>$"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! vgk"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! v0"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! V$b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! v3h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! Va\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! \<C-v>^"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! V%"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! Vi("
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>3l"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! ViW"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! \<C-v>W"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>aw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! v%"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>e"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! Vj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>2w"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! vge"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! Viw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>$h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! Vfa,"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! v2w"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! \<C-v>b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! vt "
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! \<C-v>ta"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! vf "
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>is"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! \<C-v>Fa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! Ve"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! \<C-v>B"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>t "
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! V-"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! vis"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! Vip"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! v0"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! V3h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>ip"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! vge"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! \<C-v>i("
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>fa,"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! vb"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! \<C-v>+"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! Vfa;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! Vgj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! V|"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! Vis"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! \<C-v>e;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! vt "
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! \<C-v>fa;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! V0"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! \<C-v>f "
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! Vgk"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>aw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! V2e"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! vl"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! Vi("
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! \<C-v>)"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! Vta"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! vaw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! viw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! \<C-v>iW"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! v)"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>gg"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! viw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>+"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! vi\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! vta"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! Vgg"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! \<C-v>g_"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! vl"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! vfa;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! \<C-v>E"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! Vk"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! Vas"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! \<C-v>3h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! v+"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! VFa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>gj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! vfa,"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! \<C-v>G"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! \<C-v>fa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! vgk"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! \<C-v>$"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! vi\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! \<C-v>Fa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>2e"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! \<C-v>gj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! va("
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! vfa;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>("
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! VE"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! \<C-v>ip"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! V{"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! Vg_"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! V-"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! V0"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! Vtx;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! V3h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! Vb"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! v2w"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! Vaw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! vh"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! Va\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! Vh"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! V}"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! V$"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! V2e"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! Va("
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! vf "
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! \<C-v>3l"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>tx;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! Vaw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>iw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! vas"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! V3l"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! \<C-v>$b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! Vfa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! \<C-v>G"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! \<C-v>h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! \<C-v>Ta"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! VB"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! \<C-v>e;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! v$b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! \<C-v>ip"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>fa,"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! \<C-v>ip"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! Vgk"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! vgg"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! V$h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! V("
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! \<C-v>j"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! vgj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! V$h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! VW"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>gk"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! Vh"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! v$b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>k"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! vip"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! \<C-v>gj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! \<C-v>fa,"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! v+"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! \<C-v>a\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! v3h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>a("
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! V0"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! VTa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! Vtx;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! vW"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! \<C-v>gg"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! \<C-v>gg"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>gg"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! vE"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! v2e"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! v+"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! V("
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! v$"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>fa;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! v3h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! V0"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! V+"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! \<C-v>ta"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>)"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! \<C-v>gj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! V-"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! vw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>^"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! \<C-v>f "
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>gj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>$"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! va\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! \<C-v>k"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! vw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! V$b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! VFa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! V0"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! \<C-v>-"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! \<C-v>b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! Vip"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! v)"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! V$h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! V3h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! Vj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! Va("
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>i\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>w"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! V)"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! Vas"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>iW"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! \<C-v>}"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! v%"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! \<C-v>h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! Vl"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! Ve"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! \<C-v>gg"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! \<C-v>i\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! V$b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>e"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! \<C-v>E"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! V$h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>2e"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! viW"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! Va\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! vb"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! v2w"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! Vw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>a\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! vge"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! \<C-v>3h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! v{"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! Vgk"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! Vfa;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! Vf "
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! Vh"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! Vgk"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! V-"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! vfa,"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! vge"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! VW"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! vG"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! vG"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! vg_"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>2w"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! Vaw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>E"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! \<C-v>2e"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! va\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! VTa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>}"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! V2w"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! \<C-v>$h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! ViW"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! Va("
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! V+"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! v$h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! vfa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>G"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>B"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>$h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! Vgj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! \<C-v>0"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>}"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>G"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! Viw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! vE"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! vfa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! va\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! V%"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! v$b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! VTa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! Vaw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>0"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! V{"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>3h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! \<C-v>g_"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>$b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! Vt "
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>Fa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! vE"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! v$"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! v$b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! Vb"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>l"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! \<C-v>0"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! \<C-v>gg"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! vh"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>l"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! \<C-v>|"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>f "
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>as"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>2e"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G16|"
execute "normal! \<C-v>fa,"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! Vis"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>w"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! Vge"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! Vg_"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! \<C-v>f "
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>$b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! \<C-v>ip"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>G"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! va\""
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! \<C-v>-"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! \<C-v>e"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! v|"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! v3h"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! Vf "
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! vE"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! v$"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! vas"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! V$b"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! viw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! Vt "
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! VG"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! Vgj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! VFa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>iW"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! v{"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! vTa"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! V{"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! V2w"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! Vta"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! \<C-v>gg"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! \<C-v>G"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>iW"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! \<C-v>iw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! Vaw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! V$"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! \<C-v>B"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>ge"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G4|"
execute "normal! \<C-v>ge"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! va("
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 5G3|"
execute "normal! \<C-v>2w"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 4G5|"
execute "normal! VE"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! \<C-v>W"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! vh"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G11|"
execute "normal! vaw"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 7G5|"
execute "normal! \<C-v>)"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! V)"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! V+"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 2G12|"
execute "normal! v)"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! vB"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G7|"
execute "normal! Vj"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 3G1|"
execute "normal! V)"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! Vfa;"
echo line(".") col(".") mode() string(getpos("v")[1:2])
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 1G1|"
execute "normal! \<C-v>B"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! \<C-v>W"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! y"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
"---
set report=0 expandtab shiftwidth=2 tabstop=8 nonumber norelativenumber selection=inclusive
append
alpha beta gamma
  delta (epsilon) zeta

eta	theta iota
kappa
x
mu, nu; xi.
.
execute "normal! 6G1|"
execute "normal! \<C-v>ta"
echo line(".") col(".") mode() string(getpos("v")[1:2])
execute "normal! d"
echo line(".") col(".") mode() string(getreg('"')) string(getline(1,"$"))
