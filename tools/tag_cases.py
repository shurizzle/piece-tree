#!/usr/bin/env python3
"""Writes the corpus `tag`: tags files ('tags', sorted, unsorted, folded case, binary search, 'tagcase', 'taglength',
'tagrelative', 'tagbsearch', 'tagstack'), the commands (`:tag`, `:tnext` and the rest, `:tselect`, `:tjump`, `:stag`, `:ptag`, `:pop`,
`:tags`), the keys (`CTRL-]`, `CTRL-T`, `g]`, `g CTRL-]`, `CTRL-W ]`, `CTRL-W }`), 'tagfunc', `taglist()`, `tagfiles()`,
`gettagstack()`, `settagstack()`, the completion of tag names (command line and Insert `CTRL-X CTRL-]`): fixed cases, then random ones.

Usage: python3 -I tools/tag_cases.py [seed] [count] > crates/rim/src/editor/script/cases/tag.vim (seed 1, 150 random cases), then
record it with `tools/vimscript_oracle.py`. Every case runs in a directory of its own (`CWD_CORPORA`).
"""
import random
import sys

A_C = ["#include <stdio.h>", "static int helper(int x)", "{", "  return x;", "}", "int main(void)", "{", "  return helper(1);", "}",
       "int Foo = 1;", "int foo = 2;", "char *getname (void)", "int nopat_x;", "a/b path"]
B_C = ["void other(void)", "{", "}", "int foo = 3;", "#define MAXV 10", "int FOO = 4;"]
C_H = ["int foo;", "struct s { int a; };", "int bar;"]
T = "\\t"
TAGS = [
    f"!_TAG_FILE_FORMAT{T}2{T}/extended format/",
    f"!_TAG_FILE_SORTED{T}1{T}/0=unsorted, 1=sorted, 2=foldcase/",
    f"FOO{T}b.c{T}/^int FOO = 4;$/;\"{T}v",
    f"Foo{T}a.c{T}/^int Foo = 1;$/;\"{T}v",
    f"MAXV{T}b.c{T}5;\"{T}d",
    f"foo{T}a.c{T}/^int foo = 2;$/;\"{T}v",
    f"foo{T}b.c{T}/^int foo = 3;$/;\"{T}v",
    f"foo{T}sub/c.h{T}/^int foo;$/;\"{T}v{T}file:",
    f"getname{T}a.c{T}/^char \\\\*getname (void)$/;\"{T}f",
    f"helper{T}a.c{T}/^static int helper(int x)$/;\"{T}f{T}file:",
    f"main{T}a.c{T}/^int main(void)$/;\"{T}f{T}signature:(void)",
    f"missing{T}nofile.c{T}/^x$/",
    f"nopat{T}a.c{T}/^this is not there$/;\"{T}f",
    f"nopat_x{T}a.c{T}/^int nopat_y;$/",
    f"other{T}b.c{T}/^void other(void)$/;\"{T}f{T}line:1",
    f"path{T}a.c{T}/a\\\\/b path/",
    f"s{T}sub/c.h{T}/^struct s {{ int a; }};$/;\"{T}s",
    f"up{T}a.c{T}?^int main?",
]
UNSORTED = [
    f"!_TAG_FILE_SORTED{T}0{T}/x/",
    f"zeta{T}b.c{T}1",
    f"alpha{T}a.c{T}6",
    f"foo{T}a.c{T}11",
]
FOLDED = [
    f"!_TAG_FILE_SORTED{T}2{T}/x/",
    f"alpha{T}a.c{T}6",
    f"Beta{T}a.c{T}2",
    f"gamma{T}b.c{T}1",
]
SUB_TAGS = [f"bar{T}c.h{T}3", f"foo{T}c.h{T}/^int foo;$/"]


def vlist(lines):
    return "[" + ", ".join("\"" + l.replace("\"", "\\\"") + "\"" for l in lines) + "]"


FILES = (f"call mkdir('sub', 'p') | call writefile({vlist(A_C)}, 'a.c') | call writefile({vlist(B_C)}, 'b.c')"
         f" | call writefile({vlist(C_H)}, 'sub/c.h') | call writefile({vlist(TAGS)}, 'tags')"
         f" | call writefile({vlist(UNSORTED)}, 'tags-u') | call writefile({vlist(FOLDED)}, 'tags-f')"
         f" | call writefile({vlist(SUB_TAGS)}, 'sub/tags')"
         " | call writefile(map(range(400), {i -> printf('n%03d\tb.c\t%d', i, i % 6 + 1)}), 'tags-big')")
STATE = ("echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))})"
         " gettagstack().curidx gettagstack().length")
STACK = "echo map(gettagstack().items, {_, t -> [t.tagname, t.matchnr, bufname(t.bufnr), t.from[1:]]})"

FIXED = [
    ["tag main"],
    ["tag foo"],
    ["tag foo", "tnext"],
    ["tag foo", "tnext", "tnext"],
    ["tag foo", "tnext", "tnext", "tnext"],
    ["tag foo", "tnext", "tprevious"],
    ["tag foo", "tprevious"],
    ["tag foo", "tlast"],
    ["tag foo", "tlast", "tfirst"],
    ["tag foo", "tlast", "trewind"],
    ["tag foo", "2tnext"],
    ["tag foo", "tNext"],
    ["2tag foo"],
    ["3tag foo"],
    ["9tag foo"],
    ["tag foo", "tag"],
    ["tag foo", "tag main", "pop", "tag"],
    ["tag helper"],
    ["tag helper", "pop"],
    ["tag helper", "exe \"normal \\<C-T>\""],
    ["tag helper", "tag main", "2pop"],
    ["tag helper", "tag main", "3pop"],
    ["pop"],
    ["tag"],
    ["exe \"normal \\<C-T>\""],
    ["8", "normal! fh", "exe \"normal \\<C-]>\""],
    ["8", "normal! fh", "exe \"normal \\<C-]>\"", "exe \"normal \\<C-T>\""],
    ["11", "normal! w", "exe \"normal 2\\<C-]>\""],
    ["3", "exe \"normal \\<C-]>\""],
    ["tag nosuch"],
    ["tag missing"],
    ["tag nopat"],
    ["tag nopat_x"],
    ["tag MAXV"],
    ["tag path"],
    ["tag up"],
    ["tag s"],
    ["tag other"],
    ["tag getname"],
    ["tag /^m"],
    ["tag /o"],
    ["tag /o", "tnext", "tnext"],
    ["tag /^nosuch"],
    ["tag /[", "echo 'after'"],
    ["tag FOO"],
    ["set ic", "tag FOO"],
    ["set ic", "tag FOO", "tnext"],
    ["set tc=ignore", "tag FOO"],
    ["set tc=ignore", "tag fOO"],
    ["set ic tc=match", "tag fOO"],
    ["set ic scs tc=followscs", "tag FOO"],
    ["set ic scs tc=followscs", "tag fOO"],
    ["set tc=smart", "tag foo", "tlast"],
    ["set tc=smart", "tag Foo"],
    ["set tc=nosuch"],
    ["setlocal tc=", "echo &tc &l:tc"],
    ["set tc=", "echo &tc"],
    ["set tl=2", "tag fo"],
    ["set tl=3", "tag mainx"],
    ["set tags=tags-u", "tag alpha"],
    ["set tags=tags-u", "tag foo"],
    ["set tags=tags-u", "tag zeta"],
    ["set tags=tags-f", "tag beta"],
    ["set tags=tags-f", "tag Beta"],
    ["set tags=tags-f", "tag gamma"],
    ["set tags=tags-big", "tag n250"],
    ["set tags=tags-big", "tag n000"],
    ["set tags=tags-big", "tag n399"],
    ["set tags=tags-big", "tag n400"],
    ["set tags=tags-big", "set notbs", "tag n123"],
    ["set tags=tags-big", "echo len(taglist('^n1'))"],
    ["set tags=nosuch", "tag foo"],
    ["set tags=", "tag foo"],
    ["set tags=tags,sub/tags", "tag bar"],
    ["set tags=sub/tags", "tag bar"],
    ["set tags=sub/tags", "set notr", "tag bar"],
    ["e sub/c.h", "tag bar"],
    ["e sub/c.h", "tag foo"],
    ["e sub/c.h", "echo tagfiles()"],
    ["echo tagfiles()"],
    ["set tags=./tags;", "e sub/c.h", "echo tagfiles()"],
    ["set tags=tags,tags-u", "echo tagfiles()", "tag foo", "tlast"],
    ["set notagstack", "tag main", "tag helper"],
    ["tag main", "set notagstack", "tag helper", "pop"],
    ["set cpo+=t", "tag main", "echo @/"],
    ["let @/ = 'x'", "tag main", "echo @/"],
    ["tag main", "tags"],
    ["tag foo", "tnext", "tag main", "tags"],
    ["tag foo", "tag main", "pop", "tags"],
    ["tags"],
    ["e b.c", "tag main", "tags"],
    # taglist()
    ["echo S(taglist('^main$'))"],
    ["echo S(taglist('foo'))"],
    ["echo S(taglist('foo', 'b.c'))"],
    ["echo S(taglist('^foo$', 'sub/c.h'))"],
    ["echo S(taglist(''))"],
    ["echo S(taglist('^s$')) S(taglist('MAXV')) S(taglist('other'))"],
    ["echo map(taglist('.'), 'v:val.name')"],
    ["set tags=tags-u", "echo map(taglist('a'), 'v:val.name')"],
    ["echo S(taglist('^up'))"],
    # tag stack builtins
    ["tag main", "echo S(gettagstack())"],
    ["tag main", "echo S(gettagstack(1)) S(gettagstack(9)) S(gettagstack(win_getid()))"],
    ["tag main", "split", "echo S(gettagstack())"],
    ["echo settagstack(0, {'items': [{'tagname': 'x', 'from': [0, 3, 2, 0], 'bufnr': 1, 'matchnr': 1}]})", STACK, "pop"],
    ["call settagstack(0, {'items': [{'tagname': 'x', 'from': [0, 3, 2, 0]}, {'tagname': 'y', 'from': [0, 5, 1, 0]}]})", STACK,
     "echo gettagstack().curidx", "pop", "pop"],
    ["tag main", "call settagstack(0, {'items': [{'tagname': 'z', 'from': [0, 1, 1, 0]}]}, 'a')", STACK],
    ["tag main", "tag helper", "pop", "call settagstack(0, {'items': [{'tagname': 'z', 'from': [0, 1, 1, 0]}]}, 't')", STACK],
    ["tag main", "tag helper", "call settagstack(0, {'curidx': 1})", STACK],
    ["tag main", "tag helper", "call settagstack(0, {'curidx': 9})", STACK],
    ["echo settagstack(0, {}, 'x')"],
    ["echo settagstack(0, {'items': 1})"],
    ["echo settagstack(0, 1)"],
    ["echo settagstack(99, {})"],
    ["echo settagstack(0, {}, 1)"],
    ["call settagstack(0, {'items': [{'tagname': 'x', 'from': [0, 3]}, {'from': [0, 3, 1]}, 1]})", STACK],
    ["tag main", "call settagstack(0, {'items': []}, 'r')", STACK],
    # 'tagfunc'
    ["func TF(pat, flags, info)\n  let g:args = [a:pat, a:flags, a:info]\n  return [{'name': a:pat, 'filename': 'b.c', 'cmd': '4', 'kind': 'v'}]\nendfunc",
     "set tfu=TF", "tag zzz", "echo S(g:args)"],
    ["func TF(pat, flags, info)\n  let g:args = [a:pat, a:flags, a:info]\n  return v:null\nendfunc", "set tfu=TF", "tag main", "echo S(g:args)"],
    ["func TF(pat, flags, info)\n  return 1\nendfunc", "set tfu=TF", "tag main"],
    ["func TF(pat, flags, info)\n  return [1]\nendfunc", "set tfu=TF", "tag main"],
    ["func TF(pat, flags, info)\n  return [{'name': 'x'}]\nendfunc", "set tfu=TF", "tag main"],
    ["func TF(pat, flags, info)\n  return []\nendfunc", "set tfu=TF", "tag main"],
    ["func TF(pat, flags, info)\n  tag foo\n  return v:null\nendfunc", "set tfu=TF", "tag main"],
    ["func TF(pat, flags, info)\n  call settagstack(0, {})\n  return v:null\nendfunc", "set tfu=TF", "tag main"],
    ["func TF(pat, flags, info)\n  let g:args = [a:pat, a:flags, a:info]\n  return v:null\nendfunc", "set tfu=TF",
     "8", "normal! fh", "exe \"normal \\<C-]>\"", "echo S(g:args)"],
    ["func TF(pat, flags, info)\n  let g:args = [a:pat, a:flags]\n  return v:null\nendfunc", "set tfu=TF", "tag /ma", "echo S(g:args)"],
    ["func TF(pat, flags, info)\n  let g:args = [a:pat, a:flags, a:info]\n  return [{'name': 'u', 'filename': 'a.c', 'cmd': '3', 'user_data': 'ud'}]\nendfunc",
     "set tfu=TF", "tag u", "tag u", "echo S(g:args)", "echo S(gettagstack().items[0])"],
    ["func TF(pat, flags, info)\n  return [{'name': 'x', 'filename': 'a.c', 'cmd': '2'}, {'name': 'x', 'filename': 'b.c', 'cmd': '2'}]\nendfunc",
     "set tfu=TF", "tag x", "tnext", "echo S(taglist('x'))"],
    ["set tfu={p,f,i->[{'name':p,'filename':'a.c','cmd':'/main'}]}", "tag qq"],
    ["set tfu=Nosuch", "tag main"],
    ["func TF(pat, flags, info)\n  return v:null\nendfunc", "setlocal tfu=TF", "echo &tfu &l:tfu", "e b.c", "echo &tfu"],
    # :stag, :ptag and the windows
    ["stag main"],
    ["stag nosuch"],
    ["stag missing"],
    ["vertical stag main"],
    ["stag foo", "tnext"],
    ["ptag main"],
    ["ptag main", "ppop"],
    ["ptag foo", "ptnext", "ptnext"],
    ["ptag foo", "ptlast", "ptfirst"],
    ["ptag main", "pclose"],
    ["set swb=useopen", "split b.c", "wincmd w", "stag other"],
    ["set swb=vsplit", "stag main"],
    ["wincmd ]"],
    ["8", "normal! fh", "wincmd ]"],
    ["8", "normal! fh", "exe \"normal \\<C-W>]\""],
    ["8", "normal! fh", "exe \"normal 3\\<C-W>]\""],
    ["8", "normal! fh", "exe \"normal \\<C-W>}\""],
    ["8", "normal! fh", "wincmd }"],
    ["8", "normal! fh", "exe \"normal \\<C-W>g]\\<CR>\""],
    ["8", "normal! fh", "exe \"normal \\<C-W>g\\<C-]>\""],
    ["8", "normal! fh", "exe \"normal \\<C-W>g}\""],
    ["set wfb", "tag main"],
    ["set wfb", "tag! main"],
    ["set wfb", "stag main"],
    ["call setline(1, 'changed')", "tag other"],
    ["call setline(1, 'changed')", "tag! other", "echo &modified bufname()"],
    ["call setline(1, 'changed')", "tag main"],
    ["call setline(1, 'changed')", "set hidden", "tag other", "pop"],
    # :tselect, :tjump, g] (an answer typed)
    ["call feedkeys(\"2\\r\", 't')", "tselect foo"],
    ["call feedkeys(\"\\r\", 't')", "tselect foo"],
    ["call feedkeys(\"q\\r\", 't')", "tselect foo"],
    ["call feedkeys(\"9\\r\", 't')", "tselect foo"],
    ["call feedkeys(\"1\\r\", 't')", "tselect main"],
    ["call feedkeys(\"3\\r\", 't')", "tselect /o"],
    ["call feedkeys(\"1\\r\", 't')", "tselect nosuch"],
    ["tag foo", "call feedkeys(\"3\\r\", 't')", "tselect"],
    ["cnoremap 2 3", "call feedkeys(\"2\\r\", 't')", "tselect foo"],
    ["cnoremap 2 3", "call feedkeys(\"2\\r\", 't')", "let r = input('>')", "redraw", "echo r"],
    ["call feedkeys(\"2\\r\", 't')", "tjump foo"],
    ["tjump main"],
    ["call feedkeys(\"2\\r\", 't')", "stjump foo"],
    ["call feedkeys(\"2\\r\", 't')", "stselect foo"],
    ["call feedkeys(\"2\\r\", 't')", "ptselect foo"],
    ["11", "normal! w", "call feedkeys(\"3\\r\", 't')", "normal g]"],
    ["11", "normal! w", "call feedkeys(\"3\\r\", 't')", "exe \"normal g\\<C-]>\""],
    ["6", "normal! w", "exe \"normal g\\<C-]>\""],
    ["11", "normal! wviw", "call feedkeys(\"2\\r\", 't')", "normal g]"],
    ["8", "normal! fhve", "exe \"normal \\<C-]>\""],
    ["8", "normal! fhvj", "exe \"normal \\<C-]>\""],
    ["call feedkeys(\"1\\r\", 't')", "ltag foo"],
    # the completion of tag names
    ["echo getcompletion('', 'tag')"],
    ["echo getcompletion('m', 'tag') getcompletion('M', 'tag') getcompletion('/a', 'tag')"],
    ["echo getcompletion('f', 'tag_listfiles')"],
    ["echo getcompletion('tag m', 'cmdline') getcompletion('stag fo', 'cmdline') getcompletion('tselect n', 'cmdline')"],
    ["echo getcompletiontype('tag x') getcompletiontype('ptjump x')"],
    ["set wop-=tagfile", "echo getcompletiontype('tag x')"],
    ["set tags=nosuch", "echo getcompletion('', 'tag')"],
    ["set ic", "echo getcompletion('F', 'tag')"],
    ["call feedkeys(\":tag ma\\<Tab>\\<C-B>\\\"\\<CR>\", 'tx')", "echo @:"],
    ["call feedkeys(\":tag fo\\<C-A>\\<C-B>\\\"\\<CR>\", 'tx')", "echo @:"],
    ["exe \"normal! Gom\\<C-X>\\<C-]>\"", "echo getline('.')"],
    ["exe \"normal! Gofo\\<C-X>\\<C-]>\\<C-N>\"", "echo getline('.')"],
    ["exe \"normal! Gono\\<C-X>\\<C-]>\"", "echo getline('.')"],
    ["exe \"normal! Goxyz\\<C-X>\\<C-]>\"", "echo getline('.')"],
    ["set tags=nosuch", "exe \"normal! Gom\\<C-X>\\<C-]>\"", "echo getline('.')"],
    ["set cpt=t", "exe \"normal! Goma\\<C-N>\"", "echo getline('.')"],
    ["set cpt=]", "exe \"normal! Gohe\\<C-N>\"", "echo getline('.')"],
    ["set sft", "exe \"normal! Gom\\<C-X>\\<C-]>\"", "echo getline('.')"],
    ["func TF(pat, flags, info)\n  let g:args = [a:pat, a:flags]\n  return [{'name': 'tfname', 'filename': 'a.c', 'cmd': '1'}]\nendfunc",
     "set tfu=TF", "exe \"normal! Got\\<C-X>\\<C-]>\"", "echo getline('.') S(g:args)"],
]

rng = random.Random(int(sys.argv[1]) if len(sys.argv) > 1 else 1)
SETUP = ["", "", "set hidden", "split", "set ic", "set tc=match", "set tags=tags,tags-u", "set tags=tags-u,tags", "set notbs",
         "set tl=3", "set swb=useopen", "e b.c", "e sub/c.h", "call setline(1, 'changed')"]
CMDS = ["tag {name}", "{n}tag {name}", "tag", "tnext", "{n}tnext", "tprevious", "tfirst", "tlast", "pop", "{n}pop", "stag {name}",
        "ptag {name}", "ppop", "tags", "exe \"normal \\<C-T>\"", "{line}", "normal! w", "exe \"normal \\<C-]>\"",
        "exe \"normal {n}\\<C-]>\"", "wincmd ]", "tag! {name}", "tag /{re}", "echo len(taglist('{re}'))"]
NAMES = ["foo", "main", "helper", "other", "MAXV", "s", "FOO", "Foo", "alpha", "zeta", "nosuch", "missing", "nopat", "bar", "up"]
RES = ["^f", "o", "^m", "a$", "x"]
random_cases = []
for _ in range(int(sys.argv[2]) if len(sys.argv) > 2 else 150):
    lines = [s for s in rng.sample(SETUP, rng.randint(0, 2)) if s]
    for _ in range(rng.randint(1, 4)):
        lines.append(rng.choice(CMDS).format(n=rng.randint(1, 3), name=rng.choice(NAMES), re=rng.choice(RES),
                                             line=rng.randint(1, len(A_C))))
    random_cases.append(lines)

# Neovim lists the keys of a Dictionary in the order of its hash table: `S()` sorts them.
SORT = ("func S(v)\n  if type(a:v) == v:t_dict\n    return map(sort(items(a:v)), {_, kv -> [kv[0], S(kv[1])]})\n  endif\n"
        "  return type(a:v) == v:t_list ? map(copy(a:v), {_, x -> S(x)}) : a:v\nendfunc")
out = []
for lines in FIXED + random_cases:
    out.append("\n".join([FILES, SORT, "e a.c", *lines, STATE, STACK]))
print('\n"---\n'.join(out))
