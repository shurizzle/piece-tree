#!/usr/bin/env python3
"""Writes the cases of the corpora that look at how a window lays text out and draws it, to stdout.

Usage: python3 -I tools/wrap_cases.py showbreak > crates/rim/src/editor/script/cases/showbreak.vim
Then record Neovim's answers: python3 -I tools/vimscript_oracle.py crates/rim/src/editor/script/cases/showbreak.vim

Each case sets options, text and the size of the window, moves the cursor (keys and `cursor()`), and echoes what the window says about
it (`virtcol()`, `wincol()`, `winline()`, `screenpos()`, `winsaveview()`) and what it draws (`screenstring()` of the rows of the window
and which cells share an attribute, `screenattr()` renumbered by first appearance). The seed is fixed: the output is the same every time.
"""
import random
import sys

HELP = [
    "function! Win() abort",
    "  echo ''",
    "  redraw",
    "  let [r0, c0] = win_screenpos(0)",
    "  let seen = {}",
    "  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}",
    "  let out = []",
    "  for r in range(r0, r0 + winheight(0) - 1)",
    "    let t = '' | let a = ''",
    "    for k in range(c0, c0 + winwidth(0) - 1)",
    "      let t .= screenstring(r, k)",
    "      let a .= Att(screenattr(r, k))",
    "    endfor",
    "    call add(out, t . '|' . a)",
    "  endfor",
    "  return out",
    "endfunction",
    "function! Where() abort",
    "  let sp = screenpos(win_getid(), line('.'), col('.'))",
    "  return [line('.'), col('.'), virtcol('.'), wincol(), winline(), screenrow(), screencol(), [sp.row, sp.col, sp.curscol, sp.endcol], winsaveview().leftcol, winsaveview().topline]",
    "endfunction",
]

WORDS = ["alpha", "beta", "gamma", "delta", "epsilon", "zeta", "eta", "theta", "iota", "kappa", "lambda", "mu"]
SBR = [">>", "> ", "+", "↪ ", "…", "|", "  ", "->", ">>>>", "ab", "NONE", ""]
MOVES = ["gj", "gk", "g0", "g$", "gm", "$", "0", "w", "e", "b", "10l", "30l", "60l", "100l", "j", "k", "G", "gg", "gM", "g^", "4gj", "3gk", "ge"]


def line(rnd, n):
    kind = rnd.choice(["ascii", "ascii", "words", "tabs", "wide", "mixed"])
    if kind == "ascii":
        return "".join(rnd.choice("abcdefghij") for _ in range(n))
    if kind == "words":
        out = ""
        while len(out) < n:
            out += rnd.choice(WORDS) + " "
        return out[:n]
    if kind == "tabs":
        out = ""
        while len(out) < n:
            out += rnd.choice(WORDS[:4]) + rnd.choice(["\t", "\t", " ", "\t\t"])
        return out
    if kind == "wide":
        out = ""
        while len(out) < n:
            out += rnd.choice(["日", "本", "語", "a", "bc", "é", "😀"])
        return out
    if kind == "ctrl":
        out = ""
        while len(out) < n:
            out += rnd.choice(["ab", "\x01", "cd", "\x1b", "e"])
        return out
    out = ""
    while len(out) < n:
        out += rnd.choice(["x", "yy", "\t", "日", "zzz", " "])
    return out


def q(s):
    return "'" + s.replace("'", "''") + "'"


OPTION_CASES = [
    'set sbr=>>\necho &sbr &l:sbr &g:sbr v:errmsg\nset sbr?\nsetlocal sbr?',
    'set sbr=+\necho &sbr &l:sbr &g:sbr v:errmsg\nset sbr?\nsetlocal sbr?',
    'set sbr=…\necho &sbr &l:sbr &g:sbr v:errmsg\nset sbr?\nsetlocal sbr?',
    'set sbr=NONE\necho &sbr &l:sbr &g:sbr v:errmsg\nset sbr?\nsetlocal sbr?',
    'set sbr=日\necho &sbr &l:sbr &g:sbr v:errmsg\nset sbr?\nsetlocal sbr?',
    'set sbr=ab\\ \necho &sbr &l:sbr &g:sbr v:errmsg\nset sbr?\nsetlocal sbr?',
    'set sbr=\\|\necho &sbr &l:sbr &g:sbr v:errmsg\nset sbr?\nsetlocal sbr?',
    'set sbr=>>\nsetlocal sbr=+\necho &sbr &l:sbr &g:sbr\nsetglobal sbr=-\necho &sbr &l:sbr &g:sbr\nset sbr?\nsetlocal sbr?\nsetglobal sbr?',
    'set sbr=>>\nsetlocal sbr=NONE\necho &sbr &l:sbr &g:sbr\nsetlocal sbr<\necho &sbr &l:sbr &g:sbr',
    'setlocal sbr=+\nsplit\necho &sbr &l:sbr &g:sbr\nwincmd w\necho &sbr &l:sbr &g:sbr',
    'set sbr=>>\nsplit\nsetlocal sbr=+\nwincmd w\necho &sbr &l:sbr &g:sbr\nset sbr=-\necho &sbr &l:sbr &g:sbr\nwincmd w\necho &sbr &l:sbr &g:sbr',
    'set sbr=>>\nset sbr&\necho &sbr',
    "execute 'set sbr=' . nr2char(1)\necho &sbr v:errmsg",
    "execute 'set sbr=' . nr2char(0x65e5)\necho &sbr v:errmsg",
    "let &sbr = '>>'\necho &sbr\nlet &l:sbr = '+'\necho &sbr &l:sbr &g:sbr\nlet &g:sbr = '-'\necho &sbr &l:sbr &g:sbr",
    "set sbr=>>\nset wrap\ncall setline(1, repeat('x', 100))\nredraw\necho screenstring(2, 1) screenstring(2, 2) screenstring(2, 3)\nsetlocal sbr=NONE\nredraw\necho screenstring(2, 1) screenstring(2, 2)",
    "call setline(1, repeat('x', 100))\nset sbr=+\nnormal! 90|\necho virtcol('.') wincol()\nset sbr=\nnormal! 90|\necho virtcol('.') wincol()",
    'set sbr=>>\nset sbr+=x\necho &sbr',
    "echo getcompletion('showb', 'option') getcompletion('set sbr=', 'cmdline')",
]


def showbreak():
    rnd = random.Random(61)
    cases = []
    for _ in range(420):
        sbr = rnd.choice(SBR)
        opts = ["set nonu noru nosc"]
        if sbr:
            opts.append("set sbr=" + sbr.replace(" ", "\\ ").replace("|", "\\|"))
        if rnd.random() < 0.25:
            opts.append("set nu")
        elif rnd.random() < 0.12:
            opts.append("set rnu")
        if rnd.random() < 0.15:
            opts.append("set cpo+=n")
        if rnd.random() < 0.08:
            opts.append("set nowrap")
        if rnd.random() < 0.1:
            opts.append("set ts=%d" % rnd.choice([3, 4, 8, 16]))
        if rnd.random() < 0.08:
            opts.append("set sbr=" + rnd.choice(["x", ">>"]) + " | setlocal sbr=" + rnd.choice(["NONE", "+++", ""]))
        w = rnd.choice([None, None, 40, 30, 20, 12, 61])
        # The text has to fit the window: Neovim ends a window that cuts its last line with `@@@`, which is not drawn.
        room = 14 * ((w or 80) - 8)
        count = rnd.randint(1, 3)
        sizes = [n for n in [5, 20, 79, 80, 81, 82, 90, 120, 170, 250, 400] if n < room // count] or [5]
        lines = [line(rnd, rnd.choice(sizes)) for _ in range(count)]
        b = list(opts) + HELP
        b.append("call setline(1, [%s])" % ", ".join(q(l) for l in lines))
        if w:
            b.append("vsplit")
            b.append("vertical resize %d" % w)
        b += ["let g:r = []", "normal! gg0"]
        for _ in range(rnd.randint(2, 6)):
            if rnd.random() < 0.5:
                b.append("call cursor(%d, %d)" % (rnd.randint(1, len(lines)), rnd.choice([1, 2, 40, 79, 80, 81, 82, 90, 100, 150, 200, 300, 500])))
            else:
                b.append("silent! normal! " + rnd.choice(MOVES))
            b.append("call add(g:r, Where())")
        b.append("silent! normal! gg0")
        b.append("let g:d = Win()")
        b.append("echo g:r")
        b.append("echo g:d")
        cases.append("\n".join(b))
    # at the edge: lines that end or break at the last cells, tabs and wide chars there, a 'showbreak' as wide as the window or wider,
    # typing at the break
    # (A Tab typed with 'showbreak' set and a tabstop of a few cells: Neovim fills it with other tabs than it would without, as `ins_tab`
    # counts the cells with the cells of 'showbreak'; not looked at.)
    EDGE = [r"79\|ix\<Esc>", r"80\|ix\<Esc>", r"81\|ix\<Esc>", r"A日\<Esc>", r"$ax\<Esc>", r"0iy\<Esc>", r"o\<Esc>", r"79\|a日本\<Esc>", r"gJ", r"3x"]
    for _ in range(200):
        sbr = rnd.choice([">>", "+", "12345678", "abcdefghijkl", "->", "…", "ab"])
        w = rnd.choice([None, 40, 20, 12, 8, 6])
        width = w or 80
        nu = rnd.random() < 0.25
        # (A 'showbreak' that takes all of the row, or leaves it less than 3 cells, is not laid out as Neovim does: a limit.)
        if len(sbr) > width - (4 if nu else 0) - 3:
            continue
        opts = ["set nonu noru nosc", "set sbr=" + sbr] + (["set nu"] if nu else []) + (["set cpo+=n"] if rnd.random() < 0.12 else []) + (["set ts=%d" % rnd.choice([2, 4, 8])] if rnd.random() < 0.3 else [])
        cap = max(1, (width - len(sbr)) if len(sbr) < width else 1)
        base = []
        for n in rnd.sample([width - 2, width - 1, width, width + 1, width + 2, 2 * width - 3, 2 * width - 1, 2 * width, 2 * width + 1, 3 * width + 2], 2):
            if n * 3 // max(cap, 1) < 14:
                text = ""
                while len(text) < n:
                    text += rnd.choice(["a", "b", "\t", "日", "cd", " "])
                base.append(text)
        if not base:
            base = ["abc"]
        b = list(opts) + HELP + ["call setline(1, [%s])" % ", ".join(q(l) for l in base)]
        if w:
            b += ["vsplit", "vertical resize %d" % w]
        b += ["let g:r = []", "normal! gg0"]
        for _ in range(rnd.randint(2, 5)):
            if rnd.random() < 0.55:
                b.append('execute "silent! normal! %s"' % rnd.choice(EDGE))
            else:
                b.append("silent! normal! " + rnd.choice(MOVES))
            b.append("call add(g:r, Where())")
        b += ["let g:d = Win()", "echo g:r", "echo getline(1, '$')", "echo g:d"]
        cases.append("\n".join(b))
    return cases + OPTION_CASES


def rightleft():
    rnd = random.Random(71)
    cases = []
    # (`screenrow()` and `screencol()` are not asked: Neovim moves them only when it draws a window with 'rightleft'.)
    HELP = [l.replace("screenrow(), screencol(), ", "") for l in globals()["HELP"]]
    TYPED = ["h", "l", "3h", "2l", r"\<Left>", r"\<Right>", r"\<S-Left>", r"\<S-Right>", r"\<C-Left>", r"\<C-Right>", "w", "b", "e", "0", "$", "j", "k", "gj", "gk", "x", ">>", "<<", "g$", "g0", "gm", "G", "gg", "i", "a", "A", "I", "5|", "v", "vl", "vh", "o"]
    INS = [r"ab\<Left>X", r"ab\<Right>X", r"日\<Left>\<Left>X", r"x\<S-Left>Y", r"x\<C-Right>Y", r"\<Right>\<Right>Z", r"abc\<Home>X", r"abc\<End>X", r"\<Tab>x", r"ab\<BS>X", r"\<CR>y"]
    for _ in range(420):
        opts = ["set nonu noru nosc", "set rl"]
        if rnd.random() < 0.3:
            opts.append("set nu")
        elif rnd.random() < 0.15:
            opts.append("set rnu")
        if rnd.random() < 0.15:
            opts.append("set cpo+=n")
        if rnd.random() < 0.1:
            opts.append("set nowrap")
        if rnd.random() < 0.12:
            opts.append("set sbr=" + rnd.choice([">>", "+"]))
        if rnd.random() < 0.1:
            opts.append("set ts=%d" % rnd.choice([2, 4, 8]))
        # ('cursorline' and a 'nowrap' window, with 'rightleft', are not looked at: see limitations.md.)
        if "set nowrap" in opts:
            opts.remove("set nowrap")
        w = rnd.choice([None, None, 40, 30, 20, 12])
        room = 12 * ((w or 80) - 8)
        count = rnd.randint(1, 3)
        sizes = [n for n in [3, 11, 20, 79, 80, 81, 90, 120, 170] if n < room // count] or [5]
        lines = [line(rnd, rnd.choice(sizes)) for _ in range(count)]
        b = list(opts) + HELP + ["call setline(1, [%s])" % ", ".join(q(l) for l in lines)]
        if w:
            b += ["vsplit", "vertical resize %d" % w]
        if rnd.random() < 0.15:
            b.append("setlocal norl" if rnd.random() < 0.5 else "wincmd w")
        b += ["let g:r = []", "normal! gg0"]
        for _ in range(rnd.randint(2, 6)):
            r = rnd.random()
            if r < 0.4:
                b.append('call feedkeys("%s\\<Esc>", \'xt\')' % rnd.choice(TYPED))
            elif r < 0.6:
                b.append('call feedkeys("A%s\\<Esc>", \'xt\')' % rnd.choice(INS))
            elif r < 0.8:
                b.append("call cursor(%d, %d)" % (rnd.randint(1, len(lines)), rnd.choice([1, 2, 40, 79, 80, 81, 82, 100, 150])))
            else:
                b.append("silent! normal! " + rnd.choice(MOVES))
            b.append("call add(g:r, Where())")
        b += ["let g:d = Win()", "echo g:r", "echo getline(1, '$')", "echo g:d"]
        cases.append("\n".join(b))
    # the gutter: numbers of several digits, 'relativenumber', and what is typed in Visual mode and after an operator
    VIS = [r"vlld", r"vhhd", r"Vjd", r"v$d", r"vh>", r"vl<", r"d3l", r"d3h", r"c2l\<Esc>", r"y2l", r"3>>", r"3<<", r">l", r"<h", r"dw", r"db", r"2dl", r"xp"]
    for _ in range(160):
        opts = ["set nonu noru nosc", "set rl"] + rnd.choice([["set nu"], ["set rnu"], ["set nu nuw=6"], []])
        rows = rnd.choice([5, 12, 120])
        lines = [line(rnd, rnd.choice([3, 8, 11])).replace('\t', ' ').replace('日', 'x') for _ in range(rows)]
        b = list(opts) + HELP + ["call setline(1, [%s])" % ", ".join(q(l) for l in lines)]
        w = rnd.choice([None, 40, 20])
        if w:
            b += ["vsplit", "vertical resize %d" % w]
        b += ["let g:r = []", "normal! gg0"]
        for _ in range(rnd.randint(2, 5)):
            r = rnd.random()
            if r < 0.5:
                b.append('call feedkeys("%s\\<Esc>", \'xt\')' % rnd.choice(VIS))
            elif r < 0.7:
                b.append("call cursor(%d, %d)" % (rnd.randint(1, rows), rnd.choice([1, 2, 5, 20, 40])))
            else:
                b.append('call feedkeys("%s\\<Esc>", \'xt\')' % rnd.choice(TYPED))
            b.append("call add(g:r, Where())")
        b += ["let g:d = Win()", "echo g:r", "echo getline(1, '$')", "echo g:d"]
        cases.append("\n".join(b))
    # 'rightleftcmd': the command line of `/` and `?` is drawn from the right and its Left and Right are swapped; `:` is not
    CL = ("noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>")
    for _ in range(60):
        rlc = rnd.choice(["search", "search", ""])
        win = rnd.choice(["set rl", "set norl"])
        typed = rnd.choice(["/", "?", ":"]) + rnd.choice(["foo", "a", "x y z", "日本", "abcdefghijklmnopqrstuvwxyz0123456789"])
        keys = "".join(rnd.choice([r"\<Left>", r"\<Right>", "q", "日", r"\<BS>", r"\<Home>", r"\<End>"]) + r"\<F2>" for _ in range(rnd.randint(1, 4)))
        cases.append("\n".join(["set nonu noru nosc", win, "set rlc=" + rlc, "call setline(1, ['foo bar', 'baz foo'])", "let g:r = []", CL,
                                 'call feedkeys("%s\\<F2>%s\\<Esc>", \'xt\')' % (typed, keys), "echo g:r"]))
    return cases


if __name__ == "__main__":
    mode = sys.argv[1] if len(sys.argv) > 1 else ""
    fn = {"showbreak": showbreak, "rightleft": rightleft}[mode]
    sys.stdout.write('\n"---\n'.join(fn()) + "\n")
