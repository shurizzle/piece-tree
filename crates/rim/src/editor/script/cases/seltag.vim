set report=0 nonumber norelativenumber selection=old
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 3G2|"
execute "normal! vit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 5G8|"
execute "normal! vit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 1G7|"
execute "normal! vit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 4G13|"
execute "normal! v2at"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 5G14|"
execute "normal! v2at"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 2G3|"
execute "normal! dat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 4G1|"
execute "normal! vitd"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G23|"
execute "normal! vatc"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G13|"
execute "normal! vlit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 3G12|"
execute "normal! v2it"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G3|"
execute "normal! vitip"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 3G16|"
execute "normal! vit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 1G4|"
execute "normal! vi<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 1G2|"
execute "normal! vitd"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G18|"
execute "normal! vitat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G15|"
execute "normal! vatat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 1G1|"
execute "normal! va<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G34|"
execute "normal! vit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 3G3|"
execute "normal! vitd"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 2G10|"
execute "normal! vity"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 4G11|"
execute "normal! vit\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 3G1|"
execute "normal! vitit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 2G13|"
execute "normal! vitat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G19|"
execute "normal! vit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 3G16|"
execute "normal! vitat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G40|"
execute "normal! vatat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 1G4|"
execute "normal! vitat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 2G6|"
execute "normal! va<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G17|"
execute "normal! vity"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 2G8|"
execute "normal! vitat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 1G3|"
execute "normal! va<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 5G9|"
execute "normal! vity"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 5G14|"
execute "normal! vatat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 5G6|"
execute "normal! v2it"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 2G8|"
execute "normal! vitit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G9|"
execute "normal! vitat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 1G4|"
execute "normal! vatat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 1G11|"
execute "normal! vatat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 5G12|"
execute "normal! dat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 4G1|"
execute "normal! vi<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 3G17|"
execute "normal! yit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 1G3|"
execute "normal! vitat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 2G3|"
execute "normal! vitit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 3G17|"
execute "normal! vitd"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 3G9|"
execute "normal! vity"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G24|"
execute "normal! vitit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 4G3|"
execute "normal! vitat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 3G6|"
execute "normal! dit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 3G9|"
execute "normal! vitd"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 4G3|"
execute "normal! Vit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 3G1|"
execute "normal! vi<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 2G7|"
execute "normal! vatc"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 5G7|"
execute "normal! vat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G15|"
execute "normal! cit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 5G2|"
execute "normal! vitd"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 2G13|"
execute "normal! vity"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 5G5|"
execute "normal! vit\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 5G8|"
execute "normal! cit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 2G11|"
execute "normal! vitit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 5G12|"
execute "normal! vit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 3G7|"
execute "normal! vit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G25|"
execute "normal! yit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 3G11|"
execute "normal! vitat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G14|"
execute "normal! vitd"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G8|"
execute "normal! vi<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G7|"
execute "normal! vitip"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 3G6|"
execute "normal! vitip"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G2|"
execute "normal! cit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 3G5|"
execute "normal! vitit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 5G3|"
execute "normal! vitd"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G26|"
execute "normal! vitip"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 2G10|"
execute "normal! vitd"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G8|"
execute "normal! vatat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 1G1|"
execute "normal! dat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 4G5|"
execute "normal! va<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G17|"
execute "normal! vi<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 2G2|"
execute "normal! vi<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 3G18|"
execute "normal! vat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 1G16|"
execute "normal! yit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 2G4|"
execute "normal! cit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 1G7|"
execute "normal! v2at"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 3G8|"
execute "normal! cit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 5G10|"
execute "normal! yit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 3G15|"
execute "normal! vatat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 3G3|"
execute "normal! vatc"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G7|"
execute "normal! cit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 5G11|"
execute "normal! dat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 4G6|"
execute "normal! vatat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 1G1|"
execute "normal! vatc"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 5G6|"
execute "normal! vitit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 2G6|"
execute "normal! v2it"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 1G2|"
execute "normal! vitit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G20|"
execute "normal! vatc"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 2G4|"
execute "normal! vitat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 5G2|"
execute "normal! vi<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G26|"
execute "normal! dit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G7|"
execute "normal! vit\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 1G14|"
execute "normal! va<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 1G13|"
execute "normal! va<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 2G14|"
execute "normal! vlit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G6|"
execute "normal! Vit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 2G1|"
execute "normal! dat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G16|"
execute "normal! vitd"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 3G1|"
execute "normal! va<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G26|"
execute "normal! vitd"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 3G8|"
execute "normal! v2at"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 5G4|"
execute "normal! yit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 3G10|"
execute "normal! vatc"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 3G3|"
execute "normal! Vit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 3G3|"
execute "normal! va<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 4G1|"
execute "normal! vi<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G4|"
execute "normal! va<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 1G11|"
execute "normal! vat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 1G12|"
execute "normal! vatc"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 4G3|"
execute "normal! vit\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G15|"
execute "normal! vit\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 2G9|"
execute "normal! cit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 5G7|"
execute "normal! vatc"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 3G11|"
execute "normal! va<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 5G9|"
execute "normal! vat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 1G9|"
execute "normal! vat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G21|"
execute "normal! dat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G27|"
execute "normal! dit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G29|"
execute "normal! Vit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 1G5|"
execute "normal! dat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 1G4|"
execute "normal! vatc"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G18|"
execute "normal! vatc"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 3G8|"
execute "normal! v2at"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G23|"
execute "normal! va<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 3G7|"
execute "normal! v2it"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 3G8|"
execute "normal! vi<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 2G5|"
execute "normal! vit\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 3G3|"
execute "normal! vlit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 3G16|"
execute "normal! vitip"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G28|"
execute "normal! vitat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 5G3|"
execute "normal! vatat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 2G5|"
execute "normal! cit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G30|"
execute "normal! Vit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 4G1|"
execute "normal! vatc"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 3G16|"
execute "normal! vitit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 2G3|"
execute "normal! vity"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 2G5|"
execute "normal! cit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 2G9|"
execute "normal! vit\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 4G13|"
execute "normal! v2it"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 2G15|"
execute "normal! vitat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G27|"
execute "normal! vatc"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G28|"
execute "normal! yit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 5G10|"
execute "normal! vlit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 1G1|"
execute "normal! cit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 3G4|"
execute "normal! v2it"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 4G4|"
execute "normal! cit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 2G11|"
execute "normal! vi<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 4G2|"
execute "normal! vit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G34|"
execute "normal! vatat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G7|"
execute "normal! vit\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 2G17|"
execute "normal! vitat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G24|"
execute "normal! v2at"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 1G14|"
execute "normal! va<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G5|"
execute "normal! va<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G16|"
execute "normal! vitip"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 4G1|"
execute "normal! dit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 5G16|"
execute "normal! vatc"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G27|"
execute "normal! cit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 3G11|"
execute "normal! vity"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 5G10|"
execute "normal! v2it"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G33|"
execute "normal! vlit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 2G4|"
execute "normal! v2at"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G17|"
execute "normal! vi<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G31|"
execute "normal! dat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 2G1|"
execute "normal! cit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 2G10|"
execute "normal! va<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 2G5|"
execute "normal! v2it"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 5G12|"
execute "normal! dat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G10|"
execute "normal! dat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 3G11|"
execute "normal! vitip"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 4G5|"
execute "normal! vity"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 3G6|"
execute "normal! vit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 2G3|"
execute "normal! dit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 5G4|"
execute "normal! vit\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 5G12|"
execute "normal! dat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 2G14|"
execute "normal! vitd"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 1G2|"
execute "normal! vity"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 2G5|"
execute "normal! v2it"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 3G5|"
execute "normal! vatat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 2G6|"
execute "normal! v2it"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G13|"
execute "normal! vitit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G6|"
execute "normal! vat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 1G1|"
execute "normal! v2at"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 5G13|"
execute "normal! dit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 2G1|"
execute "normal! va<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 5G9|"
execute "normal! vitat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 2G2|"
execute "normal! v2it"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 5G14|"
execute "normal! vit\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 3G9|"
execute "normal! vit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 3G1|"
execute "normal! vlit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G14|"
execute "normal! vitit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 5G9|"
execute "normal! vity"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G18|"
execute "normal! vat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 5G11|"
execute "normal! yit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 5G2|"
execute "normal! vitit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 3G12|"
execute "normal! vity"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 1G6|"
execute "normal! yit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 5G10|"
execute "normal! vatc"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 4G4|"
execute "normal! va<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G1|"
execute "normal! v2at"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 3G2|"
execute "normal! v2it"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G1|"
execute "normal! vitit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 1G12|"
execute "normal! vatc"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 1G1|"
execute "normal! vatc"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 5G1|"
execute "normal! vitd"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G2|"
execute "normal! vatc"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G33|"
execute "normal! v2at"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 3G2|"
execute "normal! vatat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 4G6|"
execute "normal! Vit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 3G1|"
execute "normal! vat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G28|"
execute "normal! vlit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 3G15|"
execute "normal! vatat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G14|"
execute "normal! vat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 1G4|"
execute "normal! vitip"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 1G5|"
execute "normal! vatat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 2G11|"
execute "normal! dat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 1G7|"
execute "normal! vit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 5G11|"
execute "normal! vitit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G12|"
execute "normal! dit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G39|"
execute "normal! vlit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 3G9|"
execute "normal! vitat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 5G3|"
execute "normal! Vit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G3|"
execute "normal! yit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 4G10|"
execute "normal! vitat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G18|"
execute "normal! v2it"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 4G11|"
execute "normal! vitit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 2G2|"
execute "normal! vit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 3G13|"
execute "normal! vatat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G19|"
execute "normal! v2at"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 3G17|"
execute "normal! vitat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 5G5|"
execute "normal! yit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 3G15|"
execute "normal! vitit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 5G16|"
execute "normal! v2it"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G38|"
execute "normal! vity"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G5|"
execute "normal! vat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 1G2|"
execute "normal! dat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 1G1|"
execute "normal! vi<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 5G3|"
execute "normal! vitit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 5G12|"
execute "normal! v2it"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 1G7|"
execute "normal! dit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 2G2|"
execute "normal! vit\<Esc>"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G29|"
execute "normal! v2at"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 5G8|"
execute "normal! cit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 2G3|"
execute "normal! vat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 3G5|"
execute "normal! vatat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 2G7|"
execute "normal! dat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G7|"
execute "normal! vit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 1G6|"
execute "normal! vitat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 3G3|"
execute "normal! va<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G9|"
execute "normal! v2it"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 5G13|"
execute "normal! v2at"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 2G6|"
execute "normal! vitip"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 4G10|"
execute "normal! dat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 2G6|"
execute "normal! v2at"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 5G11|"
execute "normal! vitd"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 4G4|"
execute "normal! vitip"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 3G15|"
execute "normal! cit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 2G12|"
execute "normal! vi<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G17|"
execute "normal! cit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G24|"
execute "normal! vitd"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G27|"
execute "normal! Vit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 2G8|"
execute "normal! dit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<a
  href="x">
text
</a>
<b></b> <c> </c>
.
execute "normal! 5G11|"
execute "normal! yit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 2G11|"
execute "normal! v2it"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 1G10|"
execute "normal! Vit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G5|"
execute "normal! Vit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 4G12|"
execute "normal! vatat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G23|"
execute "normal! vitat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 5G8|"
execute "normal! cit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 2G1|"
execute "normal! yit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 5G9|"
execute "normal! dat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<div class="a">
  <p>one <b>two</b> three</p>
  <span>x</span>
</div>
tail <i>z</i>
.
execute "normal! 2G1|"
execute "normal! va<"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 1G6|"
execute "normal! vatat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 4G6|"
execute "normal! dat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 2G5|"
execute "normal! v2it"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 2G2|"
execute "normal! vitat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 4G3|"
execute "normal! vlit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=exclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 1G34|"
execute "normal! vatc"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=old
append
<p>one
two</p>

<p>three</p>
.
execute "normal! 2G4|"
execute "normal! dit"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber selection=inclusive
append
<ul><li>a</li><li>b <em>c</em></li></ul>
<br> <p>para</p>
<a href="x">y</a>
.
execute "normal! 2G17|"
execute "normal! vatat"
echo line(".") col(".") mode() string(getpos("v")[1:2]) string(getreg('"'))
execute "normal! \<Esc>"
echo string(getline(1,"$"))
