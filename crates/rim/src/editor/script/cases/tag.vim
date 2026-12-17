call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag main
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag foo
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag foo
tnext
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag foo
tnext
tnext
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag foo
tnext
tnext
tnext
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag foo
tnext
tprevious
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag foo
tprevious
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag foo
tlast
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag foo
tlast
tfirst
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag foo
tlast
trewind
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag foo
2tnext
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag foo
tNext
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
2tag foo
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
3tag foo
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
9tag foo
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag foo
tag
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag foo
tag main
pop
tag
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag helper
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag helper
pop
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag helper
exe "normal \<C-T>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag helper
tag main
2pop
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag helper
tag main
3pop
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
pop
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
exe "normal \<C-T>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
8
normal! fh
exe "normal \<C-]>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
8
normal! fh
exe "normal \<C-]>"
exe "normal \<C-T>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
11
normal! w
exe "normal 2\<C-]>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
3
exe "normal \<C-]>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag nosuch
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag missing
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag nopat
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag nopat_x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag MAXV
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag path
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag up
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag s
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag other
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag getname
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag /^m
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag /o
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag /o
tnext
tnext
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag /^nosuch
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag /[
echo 'after'
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag FOO
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set ic
tag FOO
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set ic
tag FOO
tnext
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tc=ignore
tag FOO
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tc=ignore
tag fOO
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set ic tc=match
tag fOO
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set ic scs tc=followscs
tag FOO
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set ic scs tc=followscs
tag fOO
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tc=smart
tag foo
tlast
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tc=smart
tag Foo
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tc=nosuch
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
setlocal tc=
echo &tc &l:tc
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tc=
echo &tc
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tl=2
tag fo
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tl=3
tag mainx
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=tags-u
tag alpha
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=tags-u
tag foo
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=tags-u
tag zeta
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=tags-f
tag beta
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=tags-f
tag Beta
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=tags-f
tag gamma
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=tags-big
tag n250
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=tags-big
tag n000
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=tags-big
tag n399
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=tags-big
tag n400
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=tags-big
set notbs
tag n123
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=tags-big
echo len(taglist('^n1'))
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=nosuch
tag foo
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=
tag foo
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=tags,sub/tags
tag bar
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=sub/tags
tag bar
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=sub/tags
set notr
tag bar
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
e sub/c.h
tag bar
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
e sub/c.h
tag foo
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
e sub/c.h
echo tagfiles()
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
echo tagfiles()
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=./tags;
e sub/c.h
echo tagfiles()
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=tags,tags-u
echo tagfiles()
tag foo
tlast
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set notagstack
tag main
tag helper
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag main
set notagstack
tag helper
pop
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set cpo+=t
tag main
echo @/
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
let @/ = 'x'
tag main
echo @/
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag main
tags
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag foo
tnext
tag main
tags
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag foo
tag main
pop
tags
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tags
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
e b.c
tag main
tags
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
echo S(taglist('^main$'))
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
echo S(taglist('foo'))
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
echo S(taglist('foo', 'b.c'))
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
echo S(taglist('^foo$', 'sub/c.h'))
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
echo S(taglist(''))
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
echo S(taglist('^s$')) S(taglist('MAXV')) S(taglist('other'))
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
echo map(taglist('.'), 'v:val.name')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=tags-u
echo map(taglist('a'), 'v:val.name')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
echo S(taglist('^up'))
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag main
echo S(gettagstack())
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag main
echo S(gettagstack(1)) S(gettagstack(9)) S(gettagstack(win_getid()))
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag main
split
echo S(gettagstack())
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
echo settagstack(0, {'items': [{'tagname': 'x', 'from': [0, 3, 2, 0], 'bufnr': 1, 'matchnr': 1}]})
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
pop
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
call settagstack(0, {'items': [{'tagname': 'x', 'from': [0, 3, 2, 0]}, {'tagname': 'y', 'from': [0, 5, 1, 0]}]})
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
echo gettagstack().curidx
pop
pop
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag main
call settagstack(0, {'items': [{'tagname': 'z', 'from': [0, 1, 1, 0]}]}, 'a')
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag main
tag helper
pop
call settagstack(0, {'items': [{'tagname': 'z', 'from': [0, 1, 1, 0]}]}, 't')
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag main
tag helper
call settagstack(0, {'curidx': 1})
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag main
tag helper
call settagstack(0, {'curidx': 9})
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
echo settagstack(0, {}, 'x')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
echo settagstack(0, {'items': 1})
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
echo settagstack(0, 1)
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
echo settagstack(99, {})
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
echo settagstack(0, {}, 1)
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
call settagstack(0, {'items': [{'tagname': 'x', 'from': [0, 3]}, {'from': [0, 3, 1]}, 1]})
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag main
call settagstack(0, {'items': []}, 'r')
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
func TF(pat, flags, info)
  let g:args = [a:pat, a:flags, a:info]
  return [{'name': a:pat, 'filename': 'b.c', 'cmd': '4', 'kind': 'v'}]
endfunc
set tfu=TF
tag zzz
echo S(g:args)
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
func TF(pat, flags, info)
  let g:args = [a:pat, a:flags, a:info]
  return v:null
endfunc
set tfu=TF
tag main
echo S(g:args)
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
func TF(pat, flags, info)
  return 1
endfunc
set tfu=TF
tag main
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
func TF(pat, flags, info)
  return [1]
endfunc
set tfu=TF
tag main
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
func TF(pat, flags, info)
  return [{'name': 'x'}]
endfunc
set tfu=TF
tag main
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
func TF(pat, flags, info)
  return []
endfunc
set tfu=TF
tag main
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
func TF(pat, flags, info)
  tag foo
  return v:null
endfunc
set tfu=TF
tag main
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
func TF(pat, flags, info)
  call settagstack(0, {})
  return v:null
endfunc
set tfu=TF
tag main
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
func TF(pat, flags, info)
  let g:args = [a:pat, a:flags, a:info]
  return v:null
endfunc
set tfu=TF
8
normal! fh
exe "normal \<C-]>"
echo S(g:args)
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
func TF(pat, flags, info)
  let g:args = [a:pat, a:flags]
  return v:null
endfunc
set tfu=TF
tag /ma
echo S(g:args)
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
func TF(pat, flags, info)
  let g:args = [a:pat, a:flags, a:info]
  return [{'name': 'u', 'filename': 'a.c', 'cmd': '3', 'user_data': 'ud'}]
endfunc
set tfu=TF
tag u
tag u
echo S(g:args)
echo S(gettagstack().items[0])
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
func TF(pat, flags, info)
  return [{'name': 'x', 'filename': 'a.c', 'cmd': '2'}, {'name': 'x', 'filename': 'b.c', 'cmd': '2'}]
endfunc
set tfu=TF
tag x
tnext
echo S(taglist('x'))
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tfu={p,f,i->[{'name':p,'filename':'a.c','cmd':'/main'}]}
tag qq
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tfu=Nosuch
tag main
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
func TF(pat, flags, info)
  return v:null
endfunc
setlocal tfu=TF
echo &tfu &l:tfu
e b.c
echo &tfu
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
stag main
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
stag nosuch
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
stag missing
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
vertical stag main
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
stag foo
tnext
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
ptag main
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
ptag main
ppop
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
ptag foo
ptnext
ptnext
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
ptag foo
ptlast
ptfirst
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
ptag main
pclose
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set swb=useopen
split b.c
wincmd w
stag other
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set swb=vsplit
stag main
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
wincmd ]
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
8
normal! fh
wincmd ]
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
8
normal! fh
exe "normal \<C-W>]"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
8
normal! fh
exe "normal 3\<C-W>]"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
8
normal! fh
exe "normal \<C-W>}"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
8
normal! fh
wincmd }
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
8
normal! fh
exe "normal \<C-W>g]\<CR>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
8
normal! fh
exe "normal \<C-W>g\<C-]>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
8
normal! fh
exe "normal \<C-W>g}"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set wfb
tag main
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set wfb
tag! main
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set wfb
stag main
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
call setline(1, 'changed')
tag other
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
call setline(1, 'changed')
tag! other
echo &modified bufname()
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
call setline(1, 'changed')
tag main
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
call setline(1, 'changed')
set hidden
tag other
pop
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
call feedkeys("2\r", 't')
tselect foo
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
call feedkeys("\r", 't')
tselect foo
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
call feedkeys("q\r", 't')
tselect foo
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
call feedkeys("9\r", 't')
tselect foo
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
call feedkeys("1\r", 't')
tselect main
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
call feedkeys("3\r", 't')
tselect /o
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
call feedkeys("1\r", 't')
tselect nosuch
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag foo
call feedkeys("3\r", 't')
tselect
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
cnoremap 2 3
call feedkeys("2\r", 't')
tselect foo
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
cnoremap 2 3
call feedkeys("2\r", 't')
let r = input('>')
redraw
echo r
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
call feedkeys("2\r", 't')
tjump foo
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tjump main
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
call feedkeys("2\r", 't')
stjump foo
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
call feedkeys("2\r", 't')
stselect foo
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
call feedkeys("2\r", 't')
ptselect foo
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
11
normal! w
call feedkeys("3\r", 't')
normal g]
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
11
normal! w
call feedkeys("3\r", 't')
exe "normal g\<C-]>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
6
normal! w
exe "normal g\<C-]>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
11
normal! wviw
call feedkeys("2\r", 't')
normal g]
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
8
normal! fhve
exe "normal \<C-]>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
8
normal! fhvj
exe "normal \<C-]>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
call feedkeys("1\r", 't')
ltag foo
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
echo getcompletion('', 'tag')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
echo getcompletion('m', 'tag') getcompletion('M', 'tag') getcompletion('/a', 'tag')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
echo getcompletion('f', 'tag_listfiles')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
echo getcompletion('tag m', 'cmdline') getcompletion('stag fo', 'cmdline') getcompletion('tselect n', 'cmdline')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
echo getcompletiontype('tag x') getcompletiontype('ptjump x')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set wop-=tagfile
echo getcompletiontype('tag x')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=nosuch
echo getcompletion('', 'tag')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set ic
echo getcompletion('F', 'tag')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
call feedkeys(":tag ma\<Tab>\<C-B>\"\<CR>", 'tx')
echo @:
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
call feedkeys(":tag fo\<C-A>\<C-B>\"\<CR>", 'tx')
echo @:
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
exe "normal! Gom\<C-X>\<C-]>"
echo getline('.')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
exe "normal! Gofo\<C-X>\<C-]>\<C-N>"
echo getline('.')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
exe "normal! Gono\<C-X>\<C-]>"
echo getline('.')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
exe "normal! Goxyz\<C-X>\<C-]>"
echo getline('.')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=nosuch
exe "normal! Gom\<C-X>\<C-]>"
echo getline('.')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set cpt=t
exe "normal! Goma\<C-N>"
echo getline('.')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set cpt=]
exe "normal! Gohe\<C-N>"
echo getline('.')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set sft
exe "normal! Gom\<C-X>\<C-]>"
echo getline('.')
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
func TF(pat, flags, info)
  let g:args = [a:pat, a:flags]
  return [{'name': 'tfname', 'filename': 'a.c', 'cmd': '1'}]
endfunc
set tfu=TF
exe "normal! Got\<C-X>\<C-]>"
echo getline('.') S(g:args)
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
pop
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=tags,tags-u
e sub/c.h
tnext
wincmd ]
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
e sub/c.h
split
stag foo
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=tags,tags-u
tags
exe "normal \<C-T>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
exe "normal \<C-T>"
exe "normal \<C-]>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
call setline(1, 'changed')
set ic
stag missing
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
call setline(1, 'changed')
set swb=useopen
2pop
normal! w
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tags
echo len(taglist('^m'))
exe "normal \<C-T>"
tprevious
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
e b.c
10
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=tags,tags-u
set swb=useopen
tprevious
tfirst
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set notbs
exe "normal 2\<C-]>"
exe "normal \<C-]>"
normal! w
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
ptag alpha
tags
ptag alpha
wincmd ]
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
exe "normal \<C-]>"
exe "normal \<C-]>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag other
wincmd ]
tprevious
tag /^m
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tc=match
set tags=tags-u,tags
tnext
tags
normal! w
tag foo
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
exe "normal \<C-T>"
tlast
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
ppop
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=tags,tags-u
1tnext
tag
tprevious
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
exe "normal 1\<C-]>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
ppop
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set swb=useopen
set tags=tags,tags-u
5
normal! w
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set ic
tprevious
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
e sub/c.h
set hidden
tags
ppop
exe "normal \<C-]>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tprevious
stag alpha
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tc=match
1pop
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=tags-u,tags
set hidden
stag FOO
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
stag zeta
ppop
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set ic
3pop
pop
1pop
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tfirst
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
exe "normal \<C-T>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
call setline(1, 'changed')
ppop
pop
tfirst
tag missing
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=tags,tags-u
ppop
exe "normal \<C-T>"
wincmd ]
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set ic
exe "normal \<C-]>"
ptag bar
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tlast
tprevious
tlast
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
e sub/c.h
set tl=3
tlast
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
exe "normal \<C-]>"
tag! MAXV
13
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tprevious
tnext
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
3tnext
stag nopat
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
e b.c
split
2pop
echo len(taglist('^m'))
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tags
exe "normal \<C-]>"
stag MAXV
tag! zeta
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tc=match
set tl=3
exe "normal 1\<C-]>"
pop
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
split
tag alpha
tag! up
stag nosuch
echo len(taglist('x'))
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set swb=useopen
set ic
1tag nopat
ptag alpha
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
e b.c
exe "normal \<C-]>"
tag
exe "normal 2\<C-]>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
split
7
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
call setline(1, 'changed')
set hidden
normal! w
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag
tag /^f
tlast
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
exe "normal \<C-T>"
tnext
tnext
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
e b.c
tfirst
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
pop
exe "normal \<C-]>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
call setline(1, 'changed')
tprevious
tnext
1pop
exe "normal 3\<C-]>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
e sub/c.h
e b.c
tag
2pop
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tc=match
exe "normal \<C-T>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=tags,tags-u
set tc=match
tnext
tfirst
wincmd ]
exe "normal \<C-T>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
e b.c
set ic
exe "normal \<C-T>"
ptag foo
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=tags,tags-u
wincmd ]
tlast
tag missing
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
e sub/c.h
tprevious
ptag nopat
tag /o
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=tags-u,tags
exe "normal \<C-T>"
tnext
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag alpha
tag
1pop
stag main
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set swb=useopen
set tc=match
normal! w
3pop
ptag missing
exe "normal \<C-]>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
call setline(1, 'changed')
echo len(taglist('x'))
tlast
stag up
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
split
tag! helper
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
e b.c
set hidden
exe "normal \<C-T>"
3tnext
ppop
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set ic
tlast
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
3tag foo
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
echo len(taglist('x'))
stag bar
wincmd ]
ppop
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tlast
ppop
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tl=3
tfirst
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
stag bar
tfirst
tag FOO
exe "normal \<C-]>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
exe "normal \<C-T>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
normal! w
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag
3tnext
exe "normal \<C-T>"
tag! other
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
e sub/c.h
set tl=3
ptag zeta
normal! w
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set notbs
echo len(taglist('^f'))
pop
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
1tnext
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
call setline(1, 'changed')
3tag main
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tc=match
1tag alpha
tag /a$
echo len(taglist('x'))
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
stag MAXV
ppop
2tnext
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tnext
exe "normal \<C-]>"
ppop
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
call setline(1, 'changed')
set tags=tags-u,tags
3pop
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set notbs
tnext
tag
tags
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
e b.c
normal! w
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
e sub/c.h
exe "normal 1\<C-]>"
exe "normal \<C-T>"
tag
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
exe "normal 2\<C-]>"
exe "normal 3\<C-]>"
tag! FOO
wincmd ]
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
pop
tnext
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
e sub/c.h
exe "normal \<C-]>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
4
tfirst
exe "normal \<C-T>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
e b.c
pop
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
e sub/c.h
set tags=tags,tags-u
tag
exe "normal 3\<C-]>"
exe "normal \<C-T>"
echo len(taglist('x'))
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set notbs
exe "normal \<C-]>"
normal! w
wincmd ]
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set hidden
exe "normal 1\<C-]>"
tag! FOO
ptag FOO
tag /^f
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
pop
13
tnext
1tnext
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tags
tags
7
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=tags,tags-u
1tnext
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
pop
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
e b.c
set hidden
tag
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
ptag nosuch
exe "normal \<C-]>"
tag /a$
echo len(taglist('o'))
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=tags,tags-u
tag /x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tnext
tfirst
exe "normal \<C-]>"
exe "normal \<C-]>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag /^m
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set swb=useopen
set tags=tags-u,tags
tnext
echo len(taglist('o'))
pop
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set notbs
tags
2pop
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tl=3
tlast
tprevious
exe "normal \<C-T>"
stag missing
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
wincmd ]
1tnext
tag
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tlast
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set ic
set tags=tags,tags-u
tag bar
wincmd ]
tag /^m
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
e b.c
set notbs
tag s
tnext
exe "normal 1\<C-]>"
tnext
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tc=match
tag
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set swb=useopen
e b.c
tnext
normal! w
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
e b.c
set hidden
ppop
normal! w
ppop
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set notbs
3tag alpha
tlast
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set ic
normal! w
echo len(taglist('^m'))
tag! s
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set notbs
set swb=useopen
wincmd ]
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tag /^m
1pop
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=tags,tags-u
wincmd ]
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
e sub/c.h
set swb=useopen
exe "normal \<C-]>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set notbs
tag zeta
ptag FOO
1tag Foo
echo len(taglist('^f'))
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
normal! w
pop
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
call setline(1, 'changed')
wincmd ]
tprevious
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=tags,tags-u
pop
tags
stag nopat
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set notbs
set hidden
stag main
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set swb=useopen
call setline(1, 'changed')
stag main
7
echo len(taglist('o'))
stag other
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tc=match
tag! missing
exe "normal \<C-T>"
3
tag FOO
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tprevious
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
e sub/c.h
set ic
3tnext
tag FOO
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=tags,tags-u
tags
tag /x
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
ppop
tags
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
split
e b.c
tlast
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set swb=useopen
tag
normal! w
2pop
wincmd ]
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set swb=useopen
set tags=tags-u,tags
exe "normal \<C-]>"
ppop
2tnext
tprevious
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tc=match
pop
pop
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tlast
wincmd ]
tlast
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
e b.c
tag
tag /a$
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set swb=useopen
exe "normal 3\<C-]>"
tag
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
split
ptag bar
3pop
exe "normal \<C-]>"
1pop
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
e sub/c.h
wincmd ]
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
call setline(1, 'changed')
tprevious
tags
tfirst
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
split
set tags=tags,tags-u
echo len(taglist('^f'))
tnext
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tags=tags-u,tags
set notbs
pop
tag /o
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set ic
ppop
1tnext
2tag other
exe "normal \<C-]>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
tags
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
split
set notbs
normal! w
tag /^f
2tag foo
2tnext
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tl=3
tag
exe "normal 3\<C-]>"
ptag up
10
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tc=match
e sub/c.h
wincmd ]
wincmd ]
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
3tag alpha
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tc=match
exe "normal \<C-]>"
tag
exe "normal \<C-]>"
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set hidden
ptag helper
exe "normal 1\<C-]>"
normal! w
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
set tl=3
3tag main
pop
wincmd ]
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
"---
call mkdir('sub', 'p') | call writefile(["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}", "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"], 'a.c') | call writefile(["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"], 'b.c') | call writefile(["int foo;", "struct s { int a; };", "int bar;"], 'sub/c.h') | call writefile(["!_TAG_FILE_FORMAT\t2\t/extended format/", "!_TAG_FILE_SORTED\t1\t/0=unsorted, 1=sorted, 2=foldcase/", "FOO\tb.c\t/^int FOO = 4;$/;\"\tv", "Foo\ta.c\t/^int Foo = 1;$/;\"\tv", "MAXV\tb.c\t5;\"\td", "foo\ta.c\t/^int foo = 2;$/;\"\tv", "foo\tb.c\t/^int foo = 3;$/;\"\tv", "foo\tsub/c.h\t/^int foo;$/;\"\tv\tfile:", "getname\ta.c\t/^char \\*getname (void)$/;\"\tf", "helper\ta.c\t/^static int helper(int x)$/;\"\tf\tfile:", "main\ta.c\t/^int main(void)$/;\"\tf\tsignature:(void)", "missing\tnofile.c\t/^x$/", "nopat\ta.c\t/^this is not there$/;\"\tf", "nopat_x\ta.c\t/^int nopat_y;$/", "other\tb.c\t/^void other(void)$/;\"\tf\tline:1", "path\ta.c\t/a\\/b path/", "s\tsub/c.h\t/^struct s { int a; };$/;\"\ts", "up\ta.c\t?^int main?"], 'tags') | call writefile(["!_TAG_FILE_SORTED\t0\t/x/", "zeta\tb.c\t1", "alpha\ta.c\t6", "foo\ta.c\t11"], 'tags-u') | call writefile(["!_TAG_FILE_SORTED\t2\t/x/", "alpha\ta.c\t6", "Beta\ta.c\t2", "gamma\tb.c\t1"], 'tags-f') | call writefile(["bar\tc.h\t3", "foo\tc.h\t/^int foo;$/"], 'sub/tags') | call writefile(map(range(400), {i -> printf('n%03d	b.c	%d', i, i % 6 + 1)}), 'tags-big')
func S(v)
  if type(a:v) == v:t_dict
    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})
  endif
  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v
endfunc
e a.c
3pop
tfirst
echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))}) gettagstack().curidx gettagstack().length
echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})
