#!/usr/bin/env python3
"""Writes the cases of the `compl` corpus (Insert mode completion with Ctrl+N and Ctrl+P) to stdout.

Usage: python3 -I tools/compl_cases.py > crates/rim/src/editor/script/cases/compl.vim
Then record Neovim's answers: python3 -I tools/vimscript_oracle.py crates/rim/src/editor/script/cases/compl.vim

Each case sets a few lines, types keys in Insert mode with `feedkeys()` (a sequence of Ctrl+N, Ctrl+P, Ctrl+E, Ctrl+Y, Ctrl+L,
Backspace, typed chars and Enter) under some values of 'ignorecase', 'smartcase', 'infercase', 'completeopt' and 'iskeyword',
and prints the text, the cursor and what `.` makes of the same insertion on another line. The seed is fixed: the output is the same
every time.
"""
import itertools
import random
import sys
random.seed(7)
bufs = {
 "a": ["foobar food fool", "foo fa Foobaz FOOT", "fob", "fo"],
 "b": ["alpha beta", "alpine alp", "al"],
 "c": ["x-y x-z", "xy xz", "x"],
 "d": ["foo bar", "foo"],
 "e": ["", "fo"],
 "f": ["one two three", "two", "t"],
 "g": ["été étagère", "é"],
 "h": ["hello hello", "hell hel"],
}
opts = ["", "set ic", "set ic scs", "set ic inf", "set ic scs inf", "set cot=menuone", "set cot=longest", "set cot=noinsert", "set cot=noselect", "set cot=", "set cot=menu,longest", "set cot=menuone,noinsert", "set cot=menuone,noselect", "set cot=menuone,longest", "set isk+=-"]
N, P, E, Y, L, BS, CR = r"\<C-N>", r"\<C-P>", r"\<C-E>", r"\<C-Y>", r"\<C-L>", r"\<BS>", r"\<CR>"
seqs = [N, P, N+N, P+P, N+P, P+N, N+N+N, P+P+P, N+N+N+N, N+N+N+N+N, P+P+P+P+P+P, N+N+E, P+E, N+Y, N+N+Y, N+BS, N+N+BS, N+BS+BS, N+"x", N+" x", N+CR, N+L, L, N+N+L+L, BS, "x", N+"o", N+"ob", N+N+"o", P+"o", P+"oo", N+P+Y, N+E+N, N+N+E+N, P+N+N+N]
cases = []
def mk(buf, endkeys, setup, opt, extra=""):
    lines = bufs[buf]
    cases.append("\n".join([
        opt if opt else '" none',
        "call setline(1, %s)" % repr(lines).replace('"', "'") if False else "call setline(1, %s)" % ("[" + ", ".join("'" + l.replace("'", "''") + "'" for l in lines) + "]"),
        "normal! G$",
        'silent call feedkeys("A%s\\<Esc>", \'xt\')' % endkeys,
        "echo string(getline(1,'$')) line('.') col('.') &modified v:errmsg",
        "call append(line('$'), 'ZZ')",
        "normal! G$.",
        "echo string(getline(1,'$')) line('.') col('.')",
    ]))
base = list(itertools.product(bufs, seqs))
for b, sq in base:
    mk(b, sq, "", "")
for opt in opts[1:]:
    for b in "abcdh":
        for sq in random.sample(seqs, 14):
            mk(b, sq, "", opt)
# cursor after a space / non-keyword
for sq in [N, P, N+N, P+P, N+P+N]:
    cases.append("\n".join(["call setline(1, ['foo bar', 'baz '])", "normal! G$", 'silent call feedkeys("A%s\\<Esc>", \'xt\')' % sq, "echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])", "call append(line('$'), 'ZZ')", "normal! G$.", "echo string(getline(1,'$')) line('.') col('.')"]))
    cases.append("\n".join(["call setline(1, ['foo bar', ''])", "normal! G", 'silent call feedkeys("i%s\\<Esc>", \'xt\')' % sq, "echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])", "call append(line('$'), 'ZZ')", "normal! G$.", "echo string(getline(1,'$')) line('.') col('.')"]))
    cases.append("\n".join(["call setline(1, ['foo bar', 'xfo'])", "normal! G0l", 'silent call feedkeys("a%s\\<Esc>", \'xt\')' % sq, "echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])", "call append(line('$'), 'ZZ')", "normal! G$.", "echo string(getline(1,'$')) line('.') col('.')"]))
    cases.append("\n".join(["call setline(1, ['foo bar', 'fo baz'])", "normal! G0", 'silent call feedkeys("ill%s\\<Esc>", \'xt\')' % sq, "echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])", "call append(line('$'), 'ZZ')", "normal! G$.", "echo string(getline(1,'$')) line('.') col('.')"]))
    cases.append("\n".join(["call setline(1, ['foo bar', 'fo baz'])", "normal! G0", 'silent call feedkeys("3Aza%s\\<Esc>", \'xt\')' % sq, "echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])", "call append(line('$'), 'ZZ')", "normal! G$.", "echo string(getline(1,'$')) line('.') col('.')"]))
    cases.append("\n".join(["call setline(1, ['foo bar', 'fo baz'])", "normal! G0", 'silent call feedkeys("Afo%s\\<Esc>j.", \'xt\')' % sq, "echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])", "call append(line('$'), 'ZZ')", "normal! G$.", "echo string(getline(1,'$')) line('.') col('.')"]))
    cases.append("\n".join(["call setline(1, ['foo bar', 'fo baz', 'fo'])", "normal! G0", 'silent call feedkeys("A%s\\<Esc>ku", \'xt\')' % sq, "echo string(getline(1,'$')) line('.') col('.') string(getreg('.')[:0])", "call append(line('$'), 'ZZ')", "normal! G$.", "echo string(getline(1,'$')) line('.') col('.')"]))

bufs2 = {
 "u": ["Foo foo FOO fOO Foobar foobar FOOBAR", "fo", "Fo"],
 "v": ["Hello hello HELLO", "hel", "He"],
 "w": ["\u65e5\u672c\u8a9e\u30c6\u30b9\u30c8 \u65e5\u672c abc", "\u65e5", "\u65e5\u672c"],
 "x": ["a b ab abc abcd", "ab", "a"],
 "y": ["foo_bar foo-bar foo.bar fooBar", "foo", "foo_"],
}
bufs.update(bufs2)
toks = [N, P, BS, "o", "a", " ", E, Y, L, CR, "-", "F", "f", "ab"]
opts2 = ["", "set ic", "set ic scs", "set ic inf", "set ic scs inf", "set cot=menuone", "set cot=longest", "set cot=noinsert", "set cot=noselect,menuone", "set cot=", "set isk+=-", "set isk+=-,.", "set cot=menu,longest ic", "set cot=menuone,noinsert,longest"]
for k in range(900):
    b = random.choice(list(bufs))
    opt = random.choice(opts2)
    sq = "".join(random.choice(toks) for _ in range(random.randint(1, 7)))
    mk(b, sq, "", opt)
for k in range(150):
    b = random.choice(list(bufs2))
    opt = random.choice(opts2)
    sq = "".join(random.choice([N, P, "x", BS]) for _ in range(random.randint(2, 5)))
    lines = bufs[b]
    cases.append("\n".join([opt if opt else '" none', "call setline(1, %s)" % ("[" + ", ".join("'" + l.replace("'", "''") + "'" for l in lines) + "]"), "normal! G0", 'silent call feedkeys("3A%s\\<Esc>", \'xt\')' % sq, "echo string(getline(1,'$')) line('.') col('.')", "normal! u", "echo string(getline(1,'$')) line('.') col('.')"]))

sys.stdout.write('\n"---\n'.join(cases) + "\n")
