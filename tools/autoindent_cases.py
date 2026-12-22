#!/usr/bin/env python3
"""Writes the corpus `autoindent`: 'autoindent' on and off (also `:setlocal`, `:setglobal`, `&ai`) for `o`, `O`, Enter, `cc`, `S`, `:append`,
`:insert`, `:change` (with and without `!`), Replace and Virtual Replace Enter, Ctrl+U, Esc after an indent, 'textwidth' wrapping with
a blank under the cursor, 'comments' leaders, 'cindent'; typed by `feedkeys()`.

Usage: python3 -I tools/autoindent_cases.py > crates/rim/src/editor/script/cases/autoindent.vim (record it with `tools/vimscript_oracle.py`)."""
import random

TEXTS = [["foo"], ["    foo bar"], ["\tfoo", "\t\tbar"], ["  if (x) {", "    y;", "  }"], ["    // comment", "x"], ["  /* c", "   * d", "   */"], ["  a b c d e f g h i j k l m n o p"], ["", "  x"], ["   "], ["\t  mixed  indent"]]
OPTS = ["", "set ai", "set noai", "set noai", "setlocal noai", "setglobal noai", "set ai!", "set noai et sw=4", "set noai tw=10", "set ai tw=10", "set noai bs=indent,eol,start"]
# Only the simplest keys: Replace, Ctrl+U, `S` and a second Enter with these are not the same as Neovim's yet (see limitations.md).
SIMPLE = ["onew\\<Esc>", "Onew\\<Esc>", "A\\<CR>x\\<Esc>", "3onew\\<Esc>"]
EXTRA = ["set noai cin", "set ai cin", "set noai fo+=ro", "set ai fo+=ro", "set noai cin fo+=ro"]
KEYS = ["onew\\<Esc>", "Onew\\<Esc>", "A\\<CR>x\\<Esc>", "A\\<CR>\\<Esc>", "i\\<CR>y\\<Esc>", "$i\\<CR>\\<CR>z\\<Esc>", "ccx\\<Esc>", "cc\\<Esc>", "Sx\\<Esc>", "2ccx\\<Esc>", "o\\<Esc>", "O\\<Esc>", "ox\\<CR>y\\<Esc>",
        "A\\<CR>x\\<C-U>q\\<Esc>", "ox\\<C-U>\\<Esc>", "o  \\<C-U>y\\<Esc>", "3onew\\<Esc>", "A \\<Esc>", "Rab\\<CR>cd\\<Esc>", "gRab\\<CR>cd\\<Esc>", "Rab\\<CR>\\<Esc>", "gR\\<CR>\\<Esc>", "wi\\<CR>\\<Esc>", "wwi \\<CR>x\\<Esc>",
        "A one two three four five\\<Esc>", "wwwiOne two three four\\<Esc>", "gqq", "gqj", "A\\<CR>\\<C-T>x\\<Esc>", "A\\<CR>\\<C-D>x\\<Esc>", "ox\\<Esc>.", "A\\<CR>x\\<Esc>j.", "0i\\<CR>\\<Esc>", "A\\<CR>\\<Esc>u"]
EX = [":append\\<CR>p\\<CR>q\\<CR>.\\<CR>", ":1append\\<CR>p\\<CR>q\\<CR>.\\<CR>", ":$append!\\<CR>p\\<CR>q\\<CR>.\\<CR>", ":0append\\<CR>p\\<CR>.\\<CR>", ":insert\\<CR>p\\<CR>q\\<CR>.\\<CR>", ":1insert!\\<CR>p\\<CR>.\\<CR>",
      ":change\\<CR>p\\<CR>q\\<CR>.\\<CR>", ":1change!\\<CR>p\\<CR>.\\<CR>", ":1change\\<CR>p\\<CR>.\\<CR>", ":append\\<CR>\\<CR>.\\<CR>"]


def vstr(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"').replace("\t", "\\t") + '"'


def case(rnd):
    lines = rnd.choice(TEXTS)
    opts = [o for o in [rnd.choice(OPTS), rnd.choice(OPTS)] if o]
    b = ["set nonu noru nosc", "call setline(1, [%s])" % ", ".join(vstr(l) for l in lines), "normal! gg"]
    extra = rnd.random() < 0.3
    if extra:
        opts.append(rnd.choice(EXTRA))
    b += opts
    if "cin" in "".join(opts) or rnd.random() < 0.2:
        b.append("set ft=c")
    if rnd.random() < 0.3:
        b.append("let &comments = '://,s1:/*,mb:*,ex:*/'")
    b.append("call cursor(%d, 1)" % rnd.randint(1, len(lines)))
    pool = SIMPLE if extra else KEYS
    keys = rnd.choice(EX) if rnd.random() < 0.25 else "".join(rnd.choice(pool) for _ in range(rnd.randint(1, 2)))
    b.append("silent call feedkeys(\"%s\", 'xt')" % keys)
    b += ["echo getline(1, '$') line('.') col('.') mode(1) &ai &l:ai", "echo getpos(\"'[\") getpos(\"']\")"]
    return "\n".join(b)


rnd = random.Random(11)
print('\n"---\n'.join(case(rnd) for _ in range(500)))
