#!/usr/bin/env python3
"""Writes the corpus `replace`: Replace mode (`R`), Virtual Replace mode (`gR`), `gr` and `r`, typed by `feedkeys()` with the state after
each key: the text over Tabs, multibyte and wide chars, the line end, Enter, Backspace (the replace stack), Ctrl+W, Ctrl+U, Ctrl+V,
Ctrl+R, Ctrl+T, Ctrl+D, Ctrl+O, Insert, the arrows, Ctrl+N, a count, 'backspace', 'autoindent', 'textwidth', 'expandtab', 'list'; then
`.`, undo and the mode message.

Usage: python3 -I tools/replace_cases.py > crates/rim/src/editor/script/cases/replace.vim (record it with `tools/vimscript_oracle.py`)."""
import random

HELP = [
    "set nonu noru nosc",
    "let g:all = []",
    "inoremap <F2> <Cmd>call add(g:all, [mode(1), getline('.'), col('.'), line('.'), virtcol('.')])<CR>",
    "let @a = 'REG'",
]
TEXTS = [["abcdef"], ["abc", "def"], ["a\tb\tc"], ["\tx\ty"], ["héllo wörld"], ["日本語テキスト"], ["ab", ""], ["  indented line"], ["one two three four five six"], ["x"], [""], ["áb́c"], ["1234\t5678"]]
OPTS = ["", "", "", "set bs=", "set bs=indent,eol", "set et sw=4 sts=4", "set list", "set ts=4", "set sw=2 sts=-1", "set noshowmode"]
START = ["R", "R", "gR", "gR", "2R", "3gR", "lR", "$R", "AR", "0wR", "jR", "gR\\<Tab>"]
ONE = ["grz", "2grz", "rx", "3rx", "lgrz", "gr\\<Tab>", "r\\<CR>", "2r\\<CR>", "r\\<Tab>", "5r\\<Tab>", "gr日", "3gr日", "wgrz", "$grq", "4lgr\\<Tab>", "r\\<C-V>\\<Tab>", "gr\\<C-V>065"]
KEYS = ["x", "y", "Z", " ", "é", "日", "\\<Tab>", "\\<CR>", "\\<BS>", "\\<BS>", "\\<BS>", "\\<C-W>", "\\<C-U>", "\\<C-V>065", "\\<C-V>\\<Tab>", "\\<C-R>a", "\\<C-T>", "\\<C-D>",
        "\\<Left>", "\\<Right>", "\\<Insert>", "\\<C-O>l", "\\<C-N>", "\\<Del>", "\\<End>", "\\<Home>", "\\<C-H>", "ab", "123"]
AFTER = [[], [], ["normal! ."], ["normal! u"], ["normal! u", "normal! \\<C-R>"], ["normal! j0.", "echo getline(1, '$')"], ["echo @."], ["echo getpos(\"'[\") getpos(\"']\")"]]


def vstr(s):
    """A Vim string in double quotes."""
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"').replace("\t", "\\t") + '"'


def split(seq):
    out, i = [], 0
    while i < len(seq):
        if seq.startswith("\\<", i):
            j = seq.index(">", i) + 1
            # `\<C-V>065`: the digits go with it.
            out.append(seq[i:j]); i = j
        else:
            out.append(seq[i]); i += 1
    return out


def case(rnd):
    lines = rnd.choice(TEXTS)
    opts = [o for o in [rnd.choice(OPTS), rnd.choice(OPTS)] if o]
    one = rnd.random() < 0.25
    start = rnd.choice(ONE if one else START)
    keys = [] if one else [rnd.choice(KEYS) for _ in range(rnd.randint(1, 6))]
    # (A key and what it reads, `Ctrl+V 065`, `Ctrl+R a`, go together; "ab" is two keys.)
    seq = "".join(k + "\\<F2>" for k in sum(([*k] if k.isalnum() else [k] for k in keys), []))
    b = HELP + opts + ["call setline(1, [%s])" % ", ".join(vstr(l) for l in lines + ["second line", "\tthird"]), "normal! gg0"]
    tail = "" if not keys else "\\<Esc>"
    b += ['silent call feedkeys("%s\\<F2>%s%s", \'xt\')' % (start, seq, tail) if keys else 'silent call feedkeys("%s", \'xt\')' % start]
    b += ["echo g:all", "echo getline(1, '$') line('.') col('.') mode(1)"]
    b += rnd.choice(AFTER)
    b += ["echo getline(1, '$') line('.') col('.')"]
    return "\n".join(b)


def main():
    rnd = random.Random(7)
    cases = [case(rnd) for _ in range(900)]
    print('\n"---\n'.join(cases))


main()
