set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G15|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G23|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 5G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 1G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 5G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G17|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 1G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 2G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G18|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 1G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 1G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G19|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G18|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 5G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G16|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 1G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G17|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 5G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G17|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G22|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 2G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G27|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G16|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 4G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 7G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G22|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G29|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 1G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G20|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G18|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G19|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G21|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G15|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G15|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 2G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 3G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 1G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 4G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G19|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G29|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G15|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G31|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G23|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G15|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 1G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G18|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G16|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 3G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 1G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 1G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 5G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G15|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 1G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 5G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 1G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 1G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 5G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G20|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G24|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G19|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G17|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 1G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 4G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G20|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G28|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 2G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G24|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G16|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G20|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G32|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G23|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G21|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 1G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G15|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 1G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 5G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 2G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 3G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G17|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G22|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 1G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G19|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 2G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G18|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G18|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G17|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 1G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G18|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 5G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 2G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 4G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G26|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G15|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G19|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 3G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 4G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G19|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 5G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G16|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 2G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 1G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 2G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G32|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 7G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 2G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 1G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 2G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 1G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 1G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G20|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 3G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G18|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 2G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 1G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 1G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 3G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G21|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G20|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G23|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G19|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G18|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G17|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G20|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 1G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G15|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G19|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 3G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 2G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 4G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 1G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 4G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 2G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G17|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G19|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G15|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G17|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 1G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 2G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G16|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 1G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G15|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G18|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 1G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 2G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G32|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 1G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 2G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 3G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G16|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 1G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G21|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 4G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G27|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G17|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 4G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 3G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 1G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 5G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 3G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G23|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 2G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G17|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G33|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 4G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 2G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 1G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 4G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G15|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G19|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G17|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 2G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 2G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 2G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 3G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 2G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G21|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 2G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G15|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 5G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 3G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G22|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 4G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G29|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G19|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G24|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 5G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 3G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G24|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G21|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G19|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G15|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 5G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 1G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 4G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 2G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G16|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 2G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 3G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 1G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 5G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G17|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G17|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G16|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G21|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G22|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G30|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G16|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G16|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G15|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G16|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G31|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G16|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 2G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 1G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 2G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 2G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 3G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 1G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 1G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G15|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 1G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 1G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G24|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 1G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 1G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 2G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G20|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G25|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 2G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G19|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 2G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G20|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G17|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 1G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G16|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 4G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 4G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 2G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 7G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 1G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 2G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G23|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G19|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G17|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 2G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 5G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 4G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G18|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 2G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 3G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G21|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 5G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G28|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G16|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G20|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 1G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G17|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G15|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G16|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G15|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G16|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 5G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 5G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 1G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G18|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 3G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 4G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 1G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G19|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 1G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G18|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G15|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G17|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 4G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 1G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G16|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G16|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G25|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G20|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 5G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G16|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 3G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G16|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 4G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 2G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G18|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G17|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G17|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G19|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 1G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 2G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G17|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G27|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G33|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G15|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 3G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G26|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G21|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 4G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 1G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 2G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber 
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G16|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\"
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 2G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=%
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G18|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G15|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 5G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 1G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 1G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G18|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G16|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 5G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G17|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G27|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G22|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G18|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G21|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G15|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 3G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 1G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G18|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G15|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 5G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G19|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G20|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G21|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 1G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 3G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 2G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G18|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 2G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G19|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 5G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 1G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 2G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 1G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 3G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G19|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G17|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G15|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 2G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G17|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G10|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G32|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 2G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 3G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G27|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G17|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 2G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G19|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 3G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 5G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 3G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G21|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 5G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 1G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 2G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 3G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 5G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G11|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G16|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G16|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 2G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 1G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 1G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 1G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G24|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G20|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 2G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 4G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G13|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 2G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 1G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 2G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 3G6|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 5G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G28|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G20|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G15|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 5G7|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G18|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 3G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 5G19|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G5|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 4G3|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 4G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 6G16|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G16|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 6G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
/* one
 two ( */ (x)
a /* b */ ( c
  d ) e
f(g[h{i}j]k)l
.
execute "normal! 5G2|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=M rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G9|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:>,\":\" rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G17|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 2G8|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 4G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 3G4|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
#if FOO
  a(b);
#else
  c[d];
#endif
x = "a)b" + (1 \) + 2);
y = '"' + (3);
.
execute "normal! 7G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 3G12|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 2G21|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber  rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 7G1|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber mps+=<:> rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 1G14|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
(a "b" (c
 "d)" e) f
) g
h { i [ j ] }

<a href="x">y</a> {
\( not \) matched
.
execute "normal! 6G16|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
"---
set report=0 nonumber norelativenumber cpo+=% rl
append
int main(void) {
  printf("%d (", x);
  if (a[1] == '(') { b = c[2]; }
  /* comment ( */
  // line comment )
  return (x + (y * 2));
}
.
execute "normal! 4G18|"
execute "normal! %"
echo line(".") col(".")
execute "normal! d%"
echo string(getline(1,"$"))
