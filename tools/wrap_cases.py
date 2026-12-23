#!/usr/bin/env python3
"""Writes the cases of the corpora that look at how a window lays text out and draws it, to stdout.

Usage: python3 -I tools/wrap_cases.py showbreak > crates/rim/src/editor/script/cases/showbreak.vim
Then record Neovim's answers: python3 -I tools/vimscript_oracle.py crates/rim/src/editor/script/cases/showbreak.vim

Each case sets options, text and the size of the window, moves the cursor (keys and `cursor()`), and echoes what the window says about
it (`virtcol()`, `wincol()`, `winline()`, `screenpos()`, `winsaveview()`) and what it draws (`screenstring()` of the rows of the window
and which cells share an attribute, `screenattr()` renumbered by first appearance). The seed is fixed: the output is the same every time.
"""
import random
import re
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


def q_list(ls):
    return "[" + ", ".join(q(l) for l in ls) + "]"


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
    return cases + OPTION_CASES + gutter_cases()


def gutter_cases(seed=62, rl=False):
    """The sign and fold columns and the number with 'wrap', 'cpoptions' `n` and a closed fold: what the blanks of the columns and the
    rows after the first of a wrapped line draw."""
    rnd = random.Random(seed)
    cases = []
    # (`screenrow()` and `screencol()` are not asked: Neovim keeps the cursor of the last drawn screen, which here is the one of the case before.)
    HELP = [l.replace("screenrow(), screencol(), ", "") for l in globals()["HELP"]]
    for _ in range(160):
        opts = ["set nonu noru nosc"] + (["set rl"] if rl else [])
        opts += rnd.sample(["set nu", "set rnu", "set cpo+=n", "set scl=yes", "set scl=yes:2", "set fdc=2", "set fdc=1", "set cul", "set nowrap", "set sbr=>>"], rnd.randint(1, 5))
        w = rnd.choice([None, 40, 20])
        # (Text that fills the window is cut with `@@@` by Neovim: the sizes keep it in.)
        lines = [line(rnd, rnd.choice([5, 30, 60] if w else [5, 30, 60, 100])) for _ in range(rnd.randint(2, 3 if w else 5))]
        b = list(opts) + HELP + ["call setline(1, [%s])" % ", ".join(q(l) for l in lines)]
        if rnd.random() < 0.6:
            b += ["sign define SA text=>> texthl=Error numhl=Search", "sign define SB text=!! linehl=Todo"]
            for ln in rnd.sample(range(1, len(lines) + 1), rnd.randint(1, 2)):
                b.append("sign place %d line=%d name=%s buffer=1" % (rnd.randint(1, 99), ln, rnd.choice(["SA", "SB"])))
        if rnd.random() < 0.5:
            b += ["2,3fold", rnd.choice(["normal! 2Gzc", "normal! 2Gzc", "normal! 1G"])]
        if w:
            b += ["vsplit", "vertical resize %d" % w]
        b += ["let g:r = []", "normal! gg0"]
        for _ in range(rnd.randint(1, 3)):
            b.append("call cursor(%d, %d)" % (rnd.randint(1, len(lines)), rnd.choice([1, 2, 40, 79])))
            b.append("call add(g:r, Where())")
        b += ["let g:d = Win()", "echo g:r", "echo g:d"]
        cases.append("\n".join(b))
    return cases


LCS_ITEMS = ["eol:$", "eol:¶", "tab:>-", "tab:»·", "tab:<->", "tab:> ", "tab:|-+", "leadtab:..", "leadtab:·-»", "space:·", "multispace:+-", "multispace:·",
             "lead:.", "leadmultispace:..:", "leadmultispace:>-", "trail:-", "trail:~", "nbsp:+", "nbsp:⍽", "extends:>", "extends:»", "precedes:<", "precedes:«", "conceal:?"]


def lcs_line(rnd, n):
    out = rnd.choice(["", "", " ", "  ", "\t", " \t", "    "])
    while len(out) < n:
        out += rnd.choice(["alpha", "beta", "x", "日", "\u00a0", "\u202f", "\x01", "é", "gamma"]) + rnd.choice([" ", "  ", "   ", "\t", " ", "", "\t\t"])
    return out + rnd.choice(["", "", " ", "  ", "\t", " \t "])


def listchars_cases():
    """'list' with the items of 'listchars': blanks, Tabs, no-break spaces, control chars, the end of the line and, with 'nowrap', the cells
    at the edges."""
    rnd = random.Random(64)
    cases = []
    for _ in range(300):
        opts = ["set nonu noru nosc"]
        if rnd.random() < 0.9:
            opts.append("set list")
        if rnd.random() < 0.75:
            opts.append("set lcs=" + ",".join(rnd.sample(LCS_ITEMS, rnd.randint(1, 5))).replace(" ", "\\ ").replace("|", "\\|"))
        if rnd.random() < 0.3:
            opts.append("set nowrap")
        if rnd.random() < 0.2:
            opts.append("set rl")
        if rnd.random() < 0.2:
            opts.append("set ts=%d" % rnd.choice([2, 3, 4, 8]))
        if rnd.random() < 0.15:
            opts.append("set nu")
        if rnd.random() < 0.1:
            opts.append("set cul")
        # (`screenpos()` of a char in a 'nowrap' window scrolled to it, with a number column, has another column in Neovim: not copied.)
        if "set nowrap" in opts and "set nu" in opts:
            opts.remove("set nu")
        w = rnd.choice([None, None, 40, 20])
        lines = [lcs_line(rnd, rnd.choice([3, 10, 25, 45])) for _ in range(rnd.randint(1, 4))]
        b = list(opts) + HELP2 + ["call setline(1, [%s])" % ", ".join(q(l) for l in lines)]
        if w:
            b += ["vsplit", "vertical resize %d" % w]
        b += ["let g:r = []", "normal! gg0"]
        for _ in range(rnd.randint(1, 4)):
            b.append("call cursor(%d, %d)" % (rnd.randint(1, len(lines)), rnd.choice([1, 2, 5, 12, 30, 44])))
            if rnd.random() < 0.3:
                b.append("normal! %dzl" % rnd.choice([3, 10, 21]))
            b.append("call add(g:r, Where())")
        b += ["let g:d = Win()", "echo g:r", "echo g:d"]
        cases.append("\n".join(b))
    # a search match under the chars of 'listchars' and the control chars: `hl_combine_attr(char_attr, extra_attr)`. (A Visual area is not
    # compared here: headless Neovim has no 'guicursor' shape, so the cell of the cursor and the one past the line differ from a terminal's.)
    rnd = random.Random(164)
    for _ in range(100):
        opts = ["set nonu noru nosc", "set list", "set hls", "set lcs=" + ",".join(rnd.sample(LCS_ITEMS, rnd.randint(1, 5))).replace(" ", "\\ ").replace("|", "\\|")]
        opts += rnd.sample(["set nowrap", "set cul", "set rl", "set nu", "hi NonText ctermfg=5 guifg=#ff00ff", "hi Whitespace ctermbg=3 guibg=#ffff00", "hi SpecialKey cterm=bold ctermfg=6 guifg=#00ffff", "hi Search ctermbg=1 guibg=#ff0000"], rnd.randint(0, 4))
        lines = [lcs_line(rnd, rnd.choice([10, 25, 45])) for _ in range(3)]
        pat = rnd.choice([r"[ \t]", r"[ ][ ]", r"[^ ]", "a", r"[^ \t]", r".$", ".", r"\t", "\x01"])
        # (A match over a control char of a 'nowrap' window scrolled to it has the `<` of the cut cell in another group in Neovim: not copied.)
        if pat == "\x01":
            if "set nowrap" in opts:
                pat = "."
            else:
                lines[0] += "\x01"
        b = list(opts) + HELP2 + ["call setline(1, [%s])" % ", ".join(q(l) for l in lines), "let g:r = []", "normal! gg0"]
        b += ['silent execute "normal! /" . %s . "\\<CR>"' % q(pat), "normal! gg0", "let g:d = Win()", "echo g:d"]
        cases.append("\n".join(b))
    # `:list`, `:print` and `:number` (`msg_prt_line`): the same items of 'listchars', with the window's option or the `l` flag
    rnd = random.Random(165)
    for _ in range(100):
        opts = ["set nonu noru nosc"]
        if rnd.random() < 0.5:
            opts.append("set list")
        if rnd.random() < 0.8:
            opts.append("set lcs=" + ",".join(rnd.sample(LCS_ITEMS, rnd.randint(1, 6))).replace(" ", "\\ ").replace("|", "\\|"))
        opts.append("set ts=%d" % rnd.choice([2, 3, 4, 8]))
        lines = [lcs_line(rnd, rnd.choice([0, 3, 10, 25])) for _ in range(rnd.randint(1, 4))]
        cmd = rnd.choice(["%list", "%print", "%number", "%#", "%list", "1list", "%p l", "%nu l"])
        b = list(opts) + ["call setline(1, [%s])" % ", ".join(q(l) for l in lines), "redir => g:o", "silent " + cmd, "redir END", "echo split(g:o, \"\\n\", 1)"]
        cases.append("\n".join(b))
    return cases


def display_cases():
    """'display': a last line that does not fit (`@@@`, `truncate`, the `@` rows), `uhex` for the chars that cannot be printed."""
    rnd = random.Random(65)
    cases = []
    for _ in range(260):
        opts = ["set nonu noru nosc"]
        opts.append("set display=" + rnd.choice(["", "lastline", "truncate", "uhex", "lastline,uhex", "truncate,uhex", "msgsep", "lastline,truncate", "lastline,msgsep"]))
        opts += rnd.sample(["set nu", "set rnu", "set cpo+=n", "set scl=yes", "set fdc=2", "set list", "set rl", "set nowrap", "set sbr=>>", "set cul"], rnd.randint(0, 3))
        h = rnd.choice([4, 6, 8, 12])
        w = rnd.choice([None, 40, 20])
        count = rnd.randint(2, 6)
        def piece():
            kind = rnd.random()
            n = rnd.choice([10, 30, 60, 100, 160])
            if kind < 0.25:
                return "".join(rnd.choice(["日", "本", "a", "é", "x"]) for _ in range(n // 2))
            if kind < 0.45:
                return "".join(rnd.choice(["a", "b", "\x01", "\x7f", "\x1b", "é", "\u0085", "x"]) for _ in range(n // 2))
            return "".join(rnd.choice("abcdefghij ") for _ in range(n))
        lines = [piece() for _ in range(count)]
        b = list(opts) + HELP2 + ["call setline(1, [%s])" % ", ".join(q(l) for l in lines)]
        if w:
            b += ["vsplit", "vertical resize %d" % w]
        b += ["resize %d" % h, "let g:r = []", "normal! gg0"]
        for _ in range(rnd.randint(1, 3)):
            b.append("call cursor(%d, %d)" % (rnd.randint(1, len(lines)), rnd.choice([1, 2, 20, 50, 100])))
            b.append("call add(g:r, Where() + [line('w0'), line('w$')])")
        b += ["let g:d = Win()", "echo g:r", "echo g:d"]
        cases.append("\n".join(b))
    # Arabic text with a scrolled top line: the `<<<` is in the cells that are shaped
    rnd = random.Random(168)
    for _ in range(60):
        opts = ["set nonu noru nosc", "set display=" + rnd.choice(["lastline", "", "truncate", "lastline,uhex"]), rnd.choice(["set arab", "set rl", "set arab rl"])]
        opts += rnd.sample(["set nu", "set rnu", "set nu rnu", "set cpo+=n", "set cul", "set list"], rnd.randint(0, 2))
        h = rnd.choice([4, 6, 8])
        w = rnd.choice([None, 40, 20])
        lines = [ar_line(rnd, rnd.choice([60, 100, 160])) for _ in range(rnd.randint(2, 4))]
        b = list(opts) + HELP2 + ["call setline(1, [%s])" % ", ".join(q(l) for l in lines)]
        if w:
            b += ["vsplit", "vertical resize %d" % w]
        b += ["resize %d" % h, "let g:r = []", "normal! gg0"]
        for _ in range(rnd.randint(1, 4)):
            b.append("call cursor(%d, %d)" % (rnd.randint(1, len(lines)), rnd.choice([1, 40, 100, 200, 300])))
            b.append("call add(g:r, Where())")
        b += ["let g:d = Win()", "echo g:r", "echo g:d"]
        cases.append("\n".join(b))
    return cases


def brk_line(rnd, n):
    out = rnd.choice(["", "", "  ", "    ", "\t", "        ", "1. ", "  2) ", "\t- ", "10: ", "* "])
    kind = rnd.random()
    while len(out) < n:
        if kind < 0.6:
            out += rnd.choice(["alpha", "beta", "gamma", "delta-epsilon", "zeta,eta", "theta;iota", "kappa/lambda", "x", "mu.nu", "supercalifragilistic", "ab"]) + rnd.choice([" ", " ", "  ", "\t", ", ", " - "])
        elif kind < 0.8:
            out += rnd.choice(["日本語", "é", "😀", "abc", "d"]) + rnd.choice([" ", "", " ", "-"])
        else:
            out += "".join(rnd.choice("abcdef") for _ in range(rnd.randint(1, 30))) + rnd.choice([" ", " ", "!"])
    return out.rstrip(" ") if rnd.random() < 0.5 else out


def linebreak_cases():
    """'linebreak', 'breakat', 'breakindent' and 'breakindentopt', alone and with 'showbreak', 'number' and 'cpoptions' `n`."""
    rnd = random.Random(66)
    cases = []
    BRIOPT = ["shift:2", "shift:-2", "shift:4", "min:10", "min:5", "sbr", "list:3", "list:-1", "column:6", "shift:1,sbr", "min:30", "list:2,shift:1", "column:3,sbr"]
    for _ in range(360):
        opts = ["set nonu noru nosc"]
        mode = rnd.choice(["lbr", "bri", "both", "both", "bri"])
        if mode in ("lbr", "both"):
            opts.append("set lbr")
        if mode in ("bri", "both"):
            opts.append("set bri")
            if rnd.random() < 0.7:
                opts.append("set briopt=" + ",".join(rnd.sample(BRIOPT, rnd.randint(1, 2))).replace("|", "\\|"))
        if rnd.random() < 0.3:
            opts.append("set brk=" + rnd.choice([" ", ",;", "a", " -", ". ", "e"]))
        if rnd.random() < 0.35:
            opts.append("set sbr=" + rnd.choice([">>", "> ", "+", "↪ ", "|", "NONE"]).replace(" ", "\\ "))
        if rnd.random() < 0.2:
            opts.append("set nu")
        if rnd.random() < 0.1:
            opts.append("set cpo+=n")
        if rnd.random() < 0.15:
            opts.append("set ts=%d" % rnd.choice([2, 4, 8]))
        w = rnd.choice([None, 40, 30, 20])
        room = 8 * ((w or 80) - 8)
        count = rnd.randint(1, 3)
        lines = [brk_line(rnd, rnd.choice([10, 30, 60, 100, 150])) for _ in range(count)]
        b = list(opts) + HELP2 + ["call setline(1, [%s])" % ", ".join(q(l) for l in lines)]
        if w:
            b += ["vsplit", "vertical resize %d" % w]
        b += ["let g:r = []", "normal! gg0"]
        for _ in range(rnd.randint(2, 5)):
            if rnd.random() < 0.5:
                b.append("call cursor(%d, %d)" % (rnd.randint(1, len(lines)), rnd.choice([1, 2, 20, 40, 60, 80, 100, 130])))
            else:
                b.append("silent! normal! " + rnd.choice(MOVES))
            b.append("call add(g:r, Where())")
        b += ["silent! normal! gg0", "let g:d = Win()", "echo g:r", "echo g:d"]
        cases.append("\n".join(b))
    # Tabs typed at the break: `ins_tab` counts the cells of 'showbreak' and 'breakindent' in the column
    for _ in range(140):
        opts = ["set nonu noru nosc", "set ts=%d" % rnd.choice([2, 3, 4, 8])]
        opts += rnd.sample(["set lbr", "set bri", "set sbr=>>", "set sbr=+", "set et", "set sw=2", "set sts=2", "set sta", "set nu"], rnd.randint(0, 3))
        w = rnd.choice([None, 20, 30])
        lines = [brk_line(rnd, rnd.choice([20, 40, 70])) for _ in range(rnd.randint(1, 2))]
        b = list(opts) + HELP2 + ["call setline(1, [%s])" % ", ".join(q(l) for l in lines)]
        if w:
            b += ["vsplit", "vertical resize %d" % w]
        b += ["let g:r = []"]
        for _ in range(rnd.randint(2, 4)):
            b.append("call cursor(%d, %d)" % (rnd.randint(1, len(lines)), rnd.choice([1, 5, 12, 20, 25, 28, 29, 31, 40, 60])))
            b.append('call feedkeys("%s\\<Esc>", \'xt\')' % rnd.choice([r"i\<Tab>", r"a\<Tab>x\<Tab>", r"i\<Tab>\<Tab>", r"A\<Tab>", r"I\<Tab>x", r"i\<Tab>\<BS>", r"a\<Tab>\<BS>\<BS>", r"o\<Tab>x"]))
            b.append("call add(g:r, Where())")
        b += ["let g:d = Win()", "echo getline(1, '$')", "echo g:r", "echo g:d"]
        cases.append("\n".join(b))
    # 'showbreak' as wide as the row or leaving it a few cells, Tabs and wide chars at the break, also typed
    for _ in range(160):
        w = rnd.choice([5, 6, 7, 8, 10, 12, 16])
        sbr = rnd.choice([">>", ">>>>", "ab", "abcdef", "→→→", "+", "NONE", ">>>>>>>>"])
        opts = ["set nonu noru nosc", "set sbr=" + sbr, "set ts=%d" % rnd.choice([2, 3, 4, 8])]
        opts += rnd.sample(["set nu", "set cpo+=n", "set bri", "set lbr", "set et"], rnd.randint(0, 2))
        # (A 'showbreak' wider than the text of the window is the block below, in ASCII; a Tab typed or a wide char in a window that leaves the
        # text less than 4 cells, or 3 after 'showbreak', is left out: see limitations.md. The windows narrower than 'showbreak' are in: no difference.)
        lines = [brk_line(rnd, rnd.choice([10, 20, 30])) for _ in range(rnd.randint(1, 2))]
        lbr_narrow = False
        b = list(opts) + HELP2 + ["call setline(1, [%s])" % ", ".join(q(l) for l in lines), "vsplit", "vertical resize %d" % w, "let g:r = []"]
        # (A Tab typed in a window that leaves the text less than 4 cells, or less than 3 after 'showbreak', scrolls it another way in Neovim.)
        tw = w - (4 if "set nu" in opts else 0)
        roomy = tw >= 4 and not lbr_narrow
        for _ in range(rnd.randint(1, 3)):
            b.append("call cursor(%d, %d)" % (rnd.randint(1, len(lines)), rnd.choice([1, 3, 6, 9, 14, 20])))
            if rnd.random() < 0.5 and roomy:
                b.append('call feedkeys("%s\\<Esc>", \'xt\')' % rnd.choice([r"i\<Tab>", r"a\<Tab>x", r"A\<Tab>", r"i\<Tab>\<BS>"]))
            b.append("call add(g:r, Where())")
        b += ["let g:d = Win()", "echo getline(1, '$')", "echo g:r", "echo g:d"]
        cases.append("\n".join(b))
    # a 'showbreak' as wide as the text of the window: the first row, one row of 'showbreak', then `@`; the cursor in it (`w_skipcol`)
    rnd = random.Random(167)
    for _ in range(120):
        w = rnd.choice([4, 5, 6])
        sbr = rnd.choice([">" * w, ">" * (w + 2), "ab" * w])
        opts = ["set nonu noru nosc", "set sbr=" + sbr, "set ts=%d" % rnd.choice([2, 4, 8])] + rnd.sample(["set list", "set et"], rnd.randint(0, 1))
        lines = [brk_line(rnd, rnd.choice([3, 10, 30])) for _ in range(rnd.randint(1, 4))]
        b = list(opts) + HELP2 + ["call setline(1, [%s])" % ", ".join(q(l) for l in lines), "vsplit", "vertical resize %d" % w, "let g:r = []"]
        for _ in range(rnd.randint(1, 3)):
            # (With a Tab the lines are taller than the window: a cursor below the first one scrolls through a `w_botline` that a scroll only
            # approximated: not copied.)
            b.append("call cursor(%d, %d)" % (rnd.randint(1, len(lines)), rnd.choice([1, 3, 8, 15, 30, 99])))
            b.append("call add(g:r, [Where(), winsaveview().skipcol])")
        b += ["let g:d = Win()", "echo g:r", "echo g:d"]
        cases.append("\n".join(b))
    # 'formatlistpat' under `breakindentopt=list:`: the header of a list item is looked for with a Vim pattern
    rnd = random.Random(166)
    FLP = [r"^\s*\d\+[\]:.)}\t ]\s*", r"^\s*[-*+]\s\+", r"^\s*\(\d\+\|[a-z]\)[.)]\s*", r"^\d\{1,2}\.\s", r"^\s*[A-Z][.)]\s", "", r"\d\+", r"^\s*\*\s*", r"^\s*\%(-\|\d\+\.\)\s\+", r"[0-9]\+)", r"^\s*\a\+:\s*"]
    HEAD = ["1. ", "12. ", "  3) ", "- ", "* ", "  - ", "a) ", "B. ", "\t4: ", "5 ", "x: ", "(2) ", "7.8 "]
    for _ in range(100):
        opts = ["set nonu noru nosc", "set bri", "set briopt=" + rnd.choice(["list:3", "list:-1", "list:2,shift:1", "list:-1,shift:2", "list:4,min:5", "list:-1,sbr"])]
        flp = rnd.choice(FLP)
        opts.append("set flp=" + flp.replace("\\", "\\\\").replace(" ", "\\ ").replace("|", "\\|") if False else "let &flp = " + q(flp))
        if rnd.random() < 0.3:
            opts.append("set sbr=" + rnd.choice([">>", "+", "NONE"]))
        if rnd.random() < 0.2:
            opts.append("set ts=%d" % rnd.choice([2, 4, 8]))
        if rnd.random() < 0.2:
            opts.append("set nu")
        w = rnd.choice([20, 30, 40])
        lines = [rnd.choice(HEAD) + brk_line(rnd, rnd.choice([30, 60, 100])) for _ in range(rnd.randint(1, 3))]
        b = list(opts) + HELP2 + ["call setline(1, [%s])" % ", ".join(q(l) for l in lines), "vsplit", "vertical resize %d" % w, "let g:r = []", "normal! gg0"]
        for _ in range(rnd.randint(1, 3)):
            b.append("call cursor(%d, %d)" % (rnd.randint(1, len(lines)), rnd.choice([1, 20, 40, 60])))
            b.append("call add(g:r, Where())")
        b += ["let g:d = Win()", "echo getline(1, '$')", "echo g:r", "echo g:d"]
        cases.append("\n".join(b))
    return cases


AR = [chr(c) for c in list(range(0x621, 0x63b)) + list(range(0x641, 0x64b))] + ["\u067e", "\u0686", "\u0698", "\u06a9", "\u06af", "\u06cc", "\u0644\u0627", "\u0644\u0622", "\u0644\u0623", "\u0644\u0625"]
ARM = [chr(c) for c in range(0x64b, 0x653)]


def ar_line(rnd, n):
    out = ""
    while len(out) < n:
        k = rnd.random()
        if k < 0.7:
            out += rnd.choice(AR) + (rnd.choice(ARM) if rnd.random() < 0.15 else "")
        elif k < 0.85:
            out += " "
        elif k < 0.93:
            out += rnd.choice(["a", "1", "2", "-", "x", "é"])
        else:
            out += rnd.choice(["\u0644", "\u0644\u0627\u064e", "\u0640"])
    return out


def arabic_cases():
    """'arabic', 'arabicshape', 'termbidi' and 'delcombine': what is drawn of Arabic letters (the forms of their place, the ligature of a lam
    and an alef) and what deletes."""
    rnd = random.Random(68)
    cases = []
    for _ in range(200):
        opts = ["set nonu noru nosc"]
        opts.append(rnd.choice(["set arab", "set arab", "set rl", "set norl"]))
        if rnd.random() < 0.25:
            opts.append(rnd.choice(["set noarshape", "set tbidi", "set noarshape tbidi"]))
        if rnd.random() < 0.2:
            opts.append("set nu")
        if rnd.random() < 0.3:
            opts.append(rnd.choice(["set nowrap", "set list", "set cul"]))
        w = rnd.choice([None, 40, 20])
        lines = [ar_line(rnd, rnd.choice([5, 15, 30, 60])) for _ in range(rnd.randint(1, 3))]
        b = list(opts) + HELP2 + ["call setline(1, [%s])" % ", ".join(q(l) for l in lines)]
        if w:
            b += ["vsplit", "vertical resize %d" % w]
        b += ["let g:r = []", "normal! gg0"]
        for _ in range(rnd.randint(1, 4)):
            b.append("call cursor(%d, %d)" % (rnd.randint(1, len(lines)), rnd.choice([1, 2, 3, 5, 9, 14, 20, 30])))
            b.append("call add(g:r, Where())")
        b += ["let g:d = Win()", "echo g:r", "echo g:d"]
        cases.append("\n".join(b))
    # deleting with 'delcombine': a composing char or the whole cluster (the cursor on the start of a cluster, and no lam that an edit makes a
    # neighbor of an alef: the cursor follows the clusters by their number)
    NOLAM = AR
    def clusters(t):
        out, i = [], 0
        while i < len(t):
            j = i + 1
            if t[i] == "\u0644" and j < len(t) and t[j] in "\u0622\u0623\u0625\u0627":
                j += 1
            while j < len(t) and t[j] in ARM:
                j += 1
            out.append(t[i:j])
            i = j
        return out
    for _ in range(120):
        opts = ["set nonu noru nosc", rnd.choice(["set deco", "set nodeco", "set arab", "set deco arab"])]
        lines = []
        for _ in range(2):
            t = rnd.choice(["", "\u0644\u0627", "\u0644\u0623\u064e", "\u064a\u064e", "\u0644\u0627\u064f"])
            while len(t) < rnd.choice([6, 12]):
                t += rnd.choice(NOLAM) + (rnd.choice(ARM) if rnd.random() < 0.3 else "")
            lines.append(t)
        b = list(opts) + ["call setline(1, [%s])" % ", ".join(q(l) for l in lines), "let g:r = []"]
        for _ in range(rnd.randint(2, 5)):
            ln = rnd.randint(1, 2)
            cs = clusters(lines[ln - 1])
            starts = [len("".join(cs[:k]).encode()) + 1 for k in range(len(cs))]
            b.append("call cursor(%d, %d)" % (ln, rnd.choice(starts[:5])))
            keys = ["x", "X", "i\\<BS>\\<Esc>", "a\\<Del>\\<Esc>", "dl", "dh", "2x", "i\\<C-W>\\<Esc>", "s\\<Esc>", "xp"]
            # (CTRL-W over a lam and an alef that an earlier edit made neighbors deletes one cluster more in Neovim: not copied.)
            if "\u0644" in lines[ln - 1]:
                keys.remove("i\\<C-W>\\<Esc>")
            b.append('call feedkeys("%s", \'xt\')' % rnd.choice(keys))
            b.append("call add(g:r, [getline(1, '$'), col('.')])")
        b += ["echo g:r"]
        cases.append("\n".join(b))
    # an edit that makes a lam and an alef neighbors: the cursor stays at the byte, which is then inside a cluster
    for _ in range(80):
        opts = ["set nonu noru nosc", rnd.choice(["set deco", "set nodeco", "set arab"])]
        mid = rnd.choice(["\u0628", "\u0633", "x", "\u064e", "\u0639"])
        pre = rnd.choice(["", "\u0628", "\u0633\u0628"])
        post = rnd.choice(["", "\u0628", "\u0633\u0628"])
        t = pre + "\u0644" + mid + rnd.choice(["\u0627", "\u0623", "\u0622", "\u0625"]) + post
        b = list(opts) + ["call setline(1, [%s])" % q(t), "let g:r = []"]
        for _ in range(rnd.randint(1, 3)):
            at = len(pre.encode()) + 3
            b.append("call cursor(1, %d)" % at)
            b.append('call feedkeys("%s", \'xt\')' % rnd.choice(["x", "r\u0627", "r\u0633", "rb", "i\\<BS>\\<Esc>", "s\\<Esc>", "xp", "dl", "a\\<Del>\\<Esc>", "i\\<Del>\\<Esc>"]))
            b.append("call add(g:r, [getline(1, '$'), col('.')])")
        b += ["echo g:r"]
        cases.append("\n".join(b))
    # the command line: `redrawcmd` shapes it as the text of a window ('arabicshape' without 'termbidi'), also from the right
    CL = ("noremap! <F2> <Cmd>redraw<Bar>call add(g:r, [getcmdline(), getcmdpos(), getcmdtype(), join(map(range(1, &columns), 'screenstring(&lines, v:val)'), '')])<CR>")
    for _ in range(80):
        opts = ["set nonu noru nosc", rnd.choice(["set arab", "set noarab", "set arab", "set rl"]), rnd.choice(["set rlc=search", "set rlc=", "set rlc=search"])]
        if rnd.random() < 0.3:
            opts.append(rnd.choice(["set noarshape", "set tbidi"]))
        typed = "".join(rnd.choice(AR) for _ in range(rnd.randint(1, 8)))
        # (A char typed is drawn alone, as the typeahead that follows it leaves no time to draw the line again; the first key that is not a char
        # draws it all: the first row seen is left out.)
        keys = "".join(rnd.choice([r"\<Left>", r"\<Right>", r"\<BS>", r"\<Home>", r"\<End>"]) + r"\<F2>" for _ in range(rnd.randint(1, 3)))
        b = list(opts) + ["call setline(1, ['foo bar'])", "let g:r = []", CL, 'call feedkeys("%s%s\\<Left>\\<Right>\\<F2>%s\\<Esc>", \'xt\')' % (rnd.choice(["/", "?", ":"]), typed, keys), "echo g:r[1:]"]
        cases.append("\n".join(b))
    return cases


HELP2 = [l.replace("screenrow(), screencol(), ", "") for l in HELP]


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
    for n in [70, 77, 78, 79, 80, 81, 90, 160]:
        cases.append("\n".join(["set nonu noru nosc rl", "call setline(1, ['foo'])", "let g:r = []", CL, 'call feedkeys("/%s\\<F2>\\<Esc>", \'xt\')' % ("x" * (n - 1) + "y"), "echo g:r"]))
    cases.append("\n".join(["echo getcompletion('set rlc=', 'cmdline') getcompletion('set rightleftcmd=', 'cmdline')", "set rlc=", "echo &rlc getcompletion('set rlc=', 'cmdline')",
                             "echo getcompletion('set rlc=s', 'cmdline') getcompletion('set rlc=x', 'cmdline')", "silent! set rlc=bogus", "echo &rlc", "set rlc&", "echo &rlc &l:rlc"]))
    # 'number' with 'relativenumber': the number of the cursor line is left-aligned (also in a 'rightleft' window and on a closed fold)
    for _ in range(80):
        win = rnd.choice(["set rl", "set norl"])
        opts = ["set nonu noru nosc", win, "set nu", "set rnu", rnd.choice(["set nuw=4", "set nuw=6", "set nuw=10"])]
        rows = rnd.choice([5, 12, 120])
        lines = [line(rnd, rnd.choice([3, 8, 11, 40])).replace('\t', ' ').replace('日', 'x') for _ in range(rows)]
        b = list(opts) + HELP + ["call setline(1, [%s])" % ", ".join(q(l) for l in lines)]
        if rnd.random() < 0.4:
            b += ["%d,%dfold" % (2, 4), "normal! zc"]
        b += ["let g:r = []", "normal! gg0"]
        for _ in range(rnd.randint(2, 4)):
            b.append("call cursor(%d, %d)" % (rnd.randint(1, rows), rnd.choice([1, 2, 5])))
            b.append("call add(g:r, Where())")
        b += ["let g:d = Win()", "echo g:r", "echo g:d"]
        cases.append("\n".join(b))
    return cases + gutter_cases(63, True)


def tsconceal_cases():
    """What the highlights query of a tree-sitter grammar conceals (`(#set! conceal "x")`): the Lua grammar of Neovim with the query of
    `cases/tsconceal.scm`, the same file rim is given (the oracle sets it with `vim.treesitter.query.set()`)."""
    cases = []
    POOL = [
        'local x = "hello world" -- a comment',
        "print('a', 42, y)",
        "-- only a comment",
        "return { name = \"n\", n = 3 }",
        "local s = [[long",
        "string]]",
        "if x == 10 then y = 'z' end",
        "local t = {1, 2, 3} -- 日本語 comment",
        "  local longer_name = \"a string with 日本 inside\" .. 'and another'",
        "for i = 1, 100 do print(i) end",
        "x = x + 1",
        "local f = function(a, b) return a .. \"-\" .. b end",
    ]
    # Then ranges over several lines (`[[...]]`, `--[[...]]`) next to each other, under a search, a window match or a Visual area, from a
    # seed of their own: the cases above stay as they were.
    MULTI = [["local s = [[long", "string]] .. x"], ["--[[ a block", "comment ]] x = 1"], ["y = [[", "", "three 42]]"], ["--[[x", "x]] print(x)"]]
    GROUPS = ["ctermbg=4 guibg=Blue", "ctermfg=1 guifg=Red", "cterm=underline gui=underline"]
    for seed, n, more in [(240, 300, False), (241, 150, True)]:
        rnd = random.Random(seed)
        for _ in range(n):
            opts = ["set nonu noru nosc nosmd tgc", "set cole=%d" % rnd.choice([1, 2, 2, 3]), "set cocu=" + rnd.choice(["", "", "n", "nv", "nvic"])]
            for o, pr in [("set nu", 0.2), ("set nowrap", 0.25), ("set cul", 0.15), ("set list", 0.1), ("set lbr", 0.1), ("set bri", 0.1)]:
                if rnd.random() < pr:
                    opts.append(o)
            if rnd.random() < 0.25:
                opts.append("set lcs=conceal:" + rnd.choice(["#", "~"]))
            # (The batch of ranges over lines leaves the wide chars out: a hidden one at the end of a row is a bug of Neovim, see `KNOWN`.)
            lines = rnd.sample([p for p in POOL if p.isascii()] if more else POOL, rnd.randint(1, 5))
            if more:
                for m in rnd.sample(MULTI, rnd.randint(1, 2)):
                    k = rnd.randint(0, len(lines))
                    lines[k:k] = m
            w = rnd.choice([None, None, 40, 24, 14])
            b = list(opts) + ["set ft=lua"] + HELP2 + ["call setline(1, [%s])" % ", ".join(q(l) for l in lines)]
            if w:
                b += ["vsplit", "vertical resize %d" % w]
            b += ["let g:r = []", "normal! gg0"]
            for _ in range(rnd.randint(1, 4)):
                if rnd.random() < 0.6:
                    b.append("call cursor(%d, %d)" % (rnd.randint(1, len(lines)), rnd.choice([1, 2, 5, 12, 20, 30])))
                else:
                    b.append('silent! execute "normal! %s"' % rnd.choice(["w", "e", "b", "$", "0", "j", "k", "ll", "2w", "fx", "f,", "gj"]))
                b.append("redraw")
                b.append("call add(g:r, Where())")
            if more:
                if rnd.random() < 0.5:
                    b.append("set hls | let @/ = %s" % q(rnd.choice(["x", "l", "o", "42", "]]", "\\[\\[", "s"])))
                if rnd.random() < 0.5:
                    b.append("hi M1 " + rnd.choice(GROUPS))
                    b.append("call matchadd('M1', %s, %d)" % (q(rnd.choice(["x", "o", "ng", "a b", "4"])), rnd.choice([0, 10, 20])))
                if rnd.random() < 0.4:
                    b.append("call feedkeys(%s, 'xt')" % q(rnd.choice(["v", "vj", "V", "vjl", "\\<C-v>jl"])))
            # (A line whose hidden text makes it take more rows than were counted is drawn over the next one by the incremental redraw of Neovim: the screen is drawn whole.)
            b += ["redraw!", "let g:d = Win()", "echo g:r", "echo g:d"]
            cases.append("\n".join(b))
    # The cell of the line break in a Visual area that starts on text hidden up to the end of the line (`wlv.vcol == wlv.fromcol` in
    # displayed vcols): in the area's colors, in `Conceal` when the conceal goes on past the line, on the last cell of a full row.
    EOL = [
        ("", ['y = "ab"', 'z = 1'], ["call cursor(1, 8)"], "vj"),
        ("", ['y = "ab"', 'z = 1'], ["call cursor(1, 1)"], "v$"),
        ("", ['y = "ab"', 'z = 1'], ["call cursor(1, 8)"], "v$"),
        ("", ['print(z) -- cc', 'z = 1'], ["call cursor(1, 11)"], "vj"),
        ("", ['z = 1', 'print(z) -- cc'], ["call cursor(1, 1)"], "vjfc"),
        ("", ['z = 1', 'print(z) -- cc'], ["call cursor(1, 1)"], "vj$"),
        ("", ['print(z) -- cc', 'print(z) -- cc', 'z'], ["call cursor(1, 11)"], "vjj"),
        ("set cole=1", ['print(z) -- cc', 'z = 1'], ["call cursor(1, 11)"], "vj"),
        ("set cole=3", ['y = "ab"', 'z = 1'], ["call cursor(1, 8)"], "vj"),
        ("set cul", ['print(z) -- cc', 'z = 1'], ["call cursor(1, 11)"], "vj"),
        ("", ['abcdefghij = 1-- c', 'z = 1'], ["vsplit", "vertical resize 14", "call cursor(1, 16)"], "vj"),
        ("", ['abcdefghijk = 1-- c', 'z = 1'], ["vsplit", "vertical resize 14", "call cursor(1, 17)"], "vj"),
        ("set nowrap", ['abcdefghij = 1-- c', 'z = 1'], ["vsplit", "vertical resize 14", "call cursor(1, 16)"], "vj"),
        ("", ['abcdefghijklm-- c', 'z = 1'], ["vsplit", "vertical resize 14", "call cursor(1, 15)"], "vj"),
        ("", ['print(z) -- cc', 'print(z) -- cc', 'z'], ["call cursor(1, 11)"], "\\<C-v>j$"),
        ("", ['print(z)    -- cc', 'z = 1'], ["call cursor(1, 13)"], "vj"),
        ("", ['--[[x', 'x]] print(x)', 'z'], ["vsplit", "vertical resize 5", "call cursor(1, 5)"], "vj"),
        ("", ['ab --[[x', 'x]] print(x)'], ["vsplit", "vertical resize 2", "call cursor(1, 4)"], "vj"),
    ]
    for extra, lines, pre, keys in EOL:
        b = ["set nonu noru nosc nosmd tgc", "set cole=2", "set cocu=nv"] + ([extra] if extra else []) + ["set ft=lua"] + HELP2
        b += ["call setline(1, [%s])" % ", ".join(q(l) for l in lines)] + pre
        b += ["call feedkeys(\"%s\", 'xt')" % keys, "redraw!", "let g:d = Win()", "echo g:d"]
        cases.append("\n".join(b))
    return cases


def conceal_cases():
    """'conceallevel' and 'concealcursor': what a window match of the `Conceal` group hides, the replacement char, the text after it moving
    left, a Tab after it, the cursor line (concealed or not by 'concealcursor' in Normal mode) and the cursor after the hidden text."""
    rnd = random.Random(170)
    cases = []
    # (Window matches take Rust regexes in rim: only what Vim and Rust read the same.)
    PATS = [r"alpha", r"a[a-z]", r"[aeiou]", r"bb*", r"\d\d", r"xx", r"\t", r"gamma [a-z]", r"ab", r"e[a-z]", r".", "日", r"[ \t][ \t]", r"[a-d]*e", r"[ \t]"]
    # (A replacement wider than the cell it takes makes the row break earlier in Neovim: not copied, see limitations.md.)
    CH = ["", "X", "·", "ab", "+", "日", ""]
    for _ in range(400):
        opts = ["set nonu noru nosc", "set cole=%d" % rnd.choice([0, 1, 1, 2, 2, 3]), "set cocu=" + rnd.choice(["", "", "n", "n", "nv", "nvic"])]
        if rnd.random() < 0.3:
            opts.append("set lcs=conceal:" + rnd.choice(["#", "~", "·"]))
        if rnd.random() < 0.3:
            opts.append("set nowrap")
        if rnd.random() < 0.15:
            opts.append("set nu")
        if rnd.random() < 0.15:
            opts.append("set cul")
        if rnd.random() < 0.15:
            opts.append("set list")
        if rnd.random() < 0.1:
            opts.append("set bri")
        if rnd.random() < 0.2:
            opts.append("set ts=%d" % rnd.choice([2, 3, 4, 8]))
        # (Not compared: 'list' with hidden text, and 'nowrap' with 'showbreak' or 'linebreak' set, see limitations.md.)
        if rnd.random() < 0.15:
            opts.append("set sbr=" + rnd.choice([">>", "+", "↪ "]))
        if rnd.random() < 0.1:
            opts.append("set lbr")
        # ('list' with 'linebreak' or 'breakindent', and a match that ends right after a blank 'linebreak' extends: see limitations.md.)
        # (With 'list' and 'linebreak', a Tab that is `^I` (no `tab:` in 'listchars') takes the cells hidden before it in Neovim: not copied.)
        if "set list" in opts and "set lbr" in opts and any(o.startswith("set lcs=conceal") for o in opts):
            opts.remove("set lbr")
        w = rnd.choice([None, None, 40, 20, 12])
        lines = [line(rnd, rnd.choice([5, 12, 25, 45])) for _ in range(rnd.randint(1, 4))]
        n_matches = rnd.randint(1, 3)
        specs = []
        for _ in range(n_matches):
            pat = rnd.choice(PATS)
            specs.append((pat, rnd.choice(CH), rnd.choice([10, 10, 5, 0, -1]), rnd.random() < 0.2))

        # (A wide replacement over a wide char counts its cells another way in Neovim: not copied, see limitations.md.)
        if any(sp[1] == "\u65e5" for sp in specs):
            lines = [re.sub("[\u65e5\u672c\u8a9e\U0001f600]", "x", l) for l in lines]
        # (A wide replacement in a 'nowrap' window scrolled right, and 'list' with 'showbreak' and 'linebreak' over hidden text: see limitations.md.)
        if any(sp[1] == "\u65e5" for sp in specs) and "set nowrap" in opts:
            opts.remove("set nowrap")
        b = list(opts) + HELP2 + ["call setline(1, [%s])" % ", ".join(q(l) for l in lines)]
        if w:
            b += ["vsplit", "vertical resize %d" % w]
        for pat, ch, prio, use_pos in specs:
            if use_pos:
                # (The columns of `matchaddpos()` are bytes: counted from characters, a match that starts inside a char is not what Vim hides.)
                ln = rnd.randint(1, len(lines))
                k = rnd.randint(0, min(8, len(lines[ln - 1]) - 1))
                m = rnd.randint(1, 4)
                pos = "[[%d, %d, %d]]" % (ln, 1 + len(lines[ln - 1][:k].encode()), len(lines[ln - 1][k:k + m].encode()))
                b.append("call matchaddpos('Conceal', %s, %d, -1, {'conceal': %s})" % (pos, prio, q(ch)))
            else:
                b.append("call matchadd('Conceal', %s, %d, -1, {'conceal': %s})" % (q(pat), prio, q(ch)))
        if rnd.random() < 0.2:
            b.append("call matchadd('Search', %s, %d)" % (q(rnd.choice(PATS)), rnd.choice([5, 20])))
        b += ["let g:r = []", "normal! gg0"]
        for _ in range(rnd.randint(1, 4)):
            b.append("call cursor(%d, %d)" % (rnd.randint(1, len(lines)), rnd.choice([1, 2, 5, 12, 30, 44])))
            b.append("call add(g:r, Where())")
        b += ["redraw!", "let g:d = Win()", "echo g:r", "echo g:d"]
        cases.append("\n".join(b))
    # the options: values, errors, local and global values, flags
    for cmds in [
        ["set cole=2", "echo &cole &l:cole &g:cole", "setlocal cole=3", "echo &cole &l:cole &g:cole", "set cole&", "echo &cole"],
        ["silent! set cole=5", "echo &cole", "silent! set cole=-1", "echo &cole", "silent! set cole=abc", "echo &cole"],
        ["set cocu=nvic", "echo &cocu", "set cocu=nn", "echo &cocu", "silent! set cocu=x", "echo &cocu", "set cocu+=v", "echo &cocu", "set cocu-=n", "echo &cocu"],
        ["setlocal cocu=v", "echo &cocu &l:cocu &g:cocu", "setglobal cocu=i", "echo &cocu &l:cocu &g:cocu"],
        ["set cole=1 cocu=n", "vsplit", "echo &cole &cocu", "set cole=3", "wincmd w", "echo &cole", "wincmd w", "echo &cole"],
        ["echo getcompletion('set cole=', 'cmdline') getcompletion('set cocu=', 'cmdline')"],
    ]:
        cases.append("\n".join(["try"] + cmds + ["catch", "  echo v:exception", "endtry"]))
    return cases


CANON = [
    "function! Canon(x) abort",
    "  if type(a:x) == v:t_dict",
    "    return '{' . join(map(sort(keys(a:x)), {_, k -> string(k) . ': ' . Canon(a:x[k])}), ', ') . '}'",
    "  elseif type(a:x) == v:t_list",
    "    return '[' . join(map(copy(a:x), {_, v -> Canon(v)}), ', ') . ']'",
    "  endif",
    "  return string(a:x)",
    "endfunction",
    "function! Try(F) abort",
    "  try",
    "    return a:F()",
    "  catch",
    "    return v:exception",
    "  endtry",
    "endfunction",
]


def extmark_cases():
    """`nvim_buf_set_extmark()` and its relatives: the arguments, the errors, the marks after edits, the way they are listed, and the text
    they conceal."""
    rnd = random.Random(182)
    cases = []
    WORDS2 = ["alpha beta gamma", "second line here", "third", "", "日本語 text ünï", "x" * 30]

    def opts_dict():
        o = []
        if rnd.random() < 0.5:
            o.append("'end_col': %d" % rnd.choice([1, 3, 5, 8, 20, -1]))
        if rnd.random() < 0.3:
            o.append("'end_row': %d" % rnd.choice([0, 1, 2, 3]))
        if rnd.random() < 0.2:
            o.append("'id': %d" % rnd.randint(1, 9))
        if rnd.random() < 0.3:
            o.append("'right_gravity': v:%s" % rnd.choice(["true", "false"]))
        if any(x.startswith(("'end_col'", "'end_row'")) for x in o) and rnd.random() < 0.4:
            o.append("'end_right_gravity': v:%s" % rnd.choice(["true", "false"]))
        if rnd.random() < 0.2:
            o.append("'strict': v:false")
        if rnd.random() < 0.3:
            o.append("'hl_group': '%s'" % rnd.choice(["Search", "Visual", "Conceal", "Todo"]))
            if rnd.random() < 0.4:
                o.append("'priority': %d" % rnd.choice([0, 10, 100, 4096, 5000]))
        if rnd.random() < 0.3:
            o.append("'conceal': '%s'" % rnd.choice(["", "X", "ab", "·"]))
        if rnd.random() < 0.1:
            o.append("'invalidate': v:true")
        if rnd.random() < 0.1:
            o.append("'undo_restore': v:false")
        if rnd.random() < 0.05:
            o.append("'conceal_lines': ''")
        return "{" + ", ".join(o) + "}"

    EDITS = ['normal! 3ix', 'normal! 0x', 'normal! 5x', 'normal! dd', 'normal! O', 'normal! ofoo', 'normal! Ahello', 'normal! J', 'normal! yyp', 'normal! dw', 'normal! ciwQQ',
             '2,3d', '%s/a/XX/g', '1,2>', 'normal! ggdG', 'normal! u', 'normal! u', 'execute "normal! \\<C-r>"', 'normal! 3Ax', "execute 'normal! 2gg0ix'", 'normal! Gddk']
    for _ in range(260):
        lines = rnd.sample(WORDS2, rnd.randint(1, 4))
        b = ["set report=1000", "call setline(1, [%s])" % ", ".join(q(l) for l in lines)] + CANON + ["let g:ns = nvim_create_namespace('t')", "let g:ns2 = nvim_create_namespace('u')"]
        for _ in range(rnd.randint(1, 4)):
            b.append("echo Try({-> nvim_buf_set_extmark(0, %s, %d, %d, %s)})" % (rnd.choice(["g:ns", "g:ns", "g:ns2", "99"]), rnd.randint(-1, 4), rnd.randint(-1, 12), opts_dict()))
        # (Each edit is an undo step of its own, so `u` and `Ctrl-R` take back only it.)
        b.append('call feedkeys("\\<Esc>", "xt")')
        for _ in range(rnd.randint(0, 4)):
            b.append("silent! " + rnd.choice(EDITS))
            b.append('call feedkeys("\\<Esc>", "xt")')
            b.append("echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))")
        det = rnd.choice(["{}", "{'details': v:true}", "{'details': v:true, 'hl_name': v:false}", "{'limit': 2}", "{'overlap': v:true}", "{'type': 'highlight'}"])
        rng = rnd.choice(["0, -1", "-1, 0", "[0, 2], [1, 3]", "[1, 0], [0, 0]", "2, 5", "0, 3"])
        b.append("echo Try({-> Canon(nvim_buf_get_extmarks(0, %s, %s, %s))})" % (rnd.choice(["g:ns", "-1", "g:ns2", "7"]), rng, det))
        b.append("echo Try({-> Canon(nvim_buf_get_extmark_by_id(0, g:ns, %d, %s))})" % (rnd.randint(1, 6), rnd.choice(["{}", "{'details': v:true}"])))
        b.append("echo Try({-> nvim_buf_del_extmark(0, g:ns, %d)})" % rnd.randint(1, 6))
        if rnd.random() < 0.5:
            b.append("echo Try({-> nvim_buf_clear_namespace(0, %s, %d, %d)})" % (rnd.choice(["g:ns", "-1"]), rnd.randint(-1, 4 - 2), rnd.randint(-1, 4)))
        b.append("echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {}))")
        b.append("echo Canon(nvim_get_namespaces())")
        cases.append("\n".join(b))
    # marks inside text that is deleted come back with the undo
    DELS = ['normal! dd', 'normal! ggdG', 'normal! dw', 'normal! 5x', '2,3d', 'normal! J', 'normal! Gddk', 'normal! ciwQQ', '%s/a/XX/g', 'normal! 0d$', 'normal! ggVjd', 'normal! 3Ax', 'normal! ofoo', 'normal! yyp']
    for _ in range(200):
        lines = rnd.sample(WORDS2, rnd.randint(2, 4))
        b = ["set report=1000", "call setline(1, [%s])" % ", ".join(q(l) for l in lines)] + CANON + ["let g:ns = nvim_create_namespace('t')", "let g:ns2 = nvim_create_namespace('u')"]
        for _ in range(rnd.randint(2, 6)):
            b.append("echo Try({-> nvim_buf_set_extmark(0, %s, %d, %d, %s)})" % (rnd.choice(["g:ns", "g:ns", "g:ns2"]), rnd.randint(0, 3), rnd.randint(0, 12), opts_dict()))
        b.append('call feedkeys("\\<Esc>", \'xt\')')
        dump = "echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))"
        for _ in range(rnd.randint(1, 3)):
            b += ["silent! " + rnd.choice(DELS), 'call feedkeys("\\<Esc>", \'xt\')', dump]
        for k in rnd.choice([["normal! u"], ["normal! u", 'execute "normal! \\<C-r>"'], ["normal! u", "normal! u", 'execute "normal! \\<C-r>"', "normal! u"], ["normal! 2u", 'execute "normal! 2\\<C-r>"']]):
            b += ["silent! " + k, dump]
        b.append("echo Canon(nvim_get_namespaces())")
        cases.append("\n".join(b))
    # the text a mark conceals
    for _ in range(300):
        opts = ["set nonu noru nosc", "set cole=%d" % rnd.choice([1, 2, 3]), "set cocu=" + rnd.choice(["", "n"])]
        if rnd.random() < 0.3:
            opts.append("set nowrap")
        if rnd.random() < 0.2:
            opts.append("set nu")
        if rnd.random() < 0.2:
            opts.append("set lcs=conceal:#")
        lines = [line(rnd, rnd.choice([5, 12, 25, 45])) for _ in range(rnd.randint(1, 4))]
        # (A mark inside a multibyte char is not a use of the API: ASCII lines.)
        lines = [re.sub("[^ -~]", "x", l.replace("\t", " ")) for l in lines]
        w = rnd.choice([None, None, 40, 20, 12])
        b = list(opts) + HELP2 + ["call setline(1, [%s])" % ", ".join(q(l) for l in lines)]
        if w:
            b += ["vsplit", "vertical resize %d" % w]
        b.append("let ns = nvim_create_namespace('t')")
        # (Marks that overlap are looked at by the cases below, with the priorities.)
        taken = set()
        for _ in range(rnd.randint(1, 4)):
            row = rnd.randint(0, len(lines) - 1)
            col = rnd.randint(0, max(0, len(lines[row].encode()) - 1))
            end_row = row if rnd.random() < 0.8 else rnd.randint(row, len(lines) - 1)
            ecol = rnd.randint(0, 12) if end_row == row else rnd.randint(0, 8)
            if end_row == row:
                ecol += col
            span = {(row, c) for c in range(col, ecol + 1)} if end_row == row else {(row, c) for c in range(col, 200)}
            if end_row != row or span & taken:
                continue
            taken |= span
            o = ["'end_row': %d" % end_row, "'end_col': %d" % ecol, "'conceal': '%s'" % rnd.choice(["", "X", "·", "+"]), "'strict': v:false"]
            if rnd.random() < 0.3:
                o.append("'priority': %d" % rnd.choice([10, 4096, 5000]))
            if rnd.random() < 0.2:
                o.append("'hl_group': 'Todo'")
            b.append("call nvim_buf_set_extmark(0, ns, %d, %d, {%s})" % (row, col, ", ".join(o)))
        if rnd.random() < 0.2:
            b.append("call matchadd('Conceal', '[aeiou]', 10, -1, {'conceal': '+'})")
        # a search match over the marks with a `hl_group` (`hl_combine_attr(decor_attr, search_attr)`)
        if rnd.random() < 0.25:
            b.append("set hlsearch")
            b.append("let @/ = %s" % q(rnd.choice(["[aeiou]", "b", "a.", "e", "x", "a[a-c]", "c.*", "\\w\\w"])))
        b += ["let g:r = []", "normal! gg0"]
        for _ in range(rnd.randint(1, 3)):
            b.append("call cursor(%d, %d)" % (rnd.randint(1, len(lines)), rnd.choice([1, 2, 5, 12, 30])))
            b.append("call add(g:r, Where())")
        b += ["let g:d = Win()", "echo g:r", "echo g:d"]
        cases.append("\n".join(b))
    return cases


def conceallines_cases():
    """Lines hidden by `conceal_lines` marks: the window rows, the top and bottom line, `winline()`, and where the cursor and the scroll
    commands go."""
    rnd = random.Random(190)
    cases = []
    OPS = ["j", "k", "3j", "2k", "G", "gg", "H", "M", "L", "2H", "2L", "zt", "zz", "zb", r"\<C-e>", r"\<C-y>", r"3\<C-e>", r"2\<C-y>", r"\<C-d>", r"\<C-u>", r"\<C-f>", r"\<C-b>", "5G", "12G", "20G", "dd", "x", r"ofoo\<Esc>", "zj", "zk", "}", "{", "%", "gj", "gk", "50%"]
    for _ in range(500):
        n = rnd.randint(8, 45)
        lines = []
        for i in range(n):
            lines.append("".join(rnd.choice("abcdefghij ") for _ in range(rnd.choice([3, 8, 8, 20, 50, 130]))).rstrip() or "x")
        cocu = rnd.choice(["", "", "n", "nv"])
        # (With the cursor on a concealed line `winline()` follows the lines Neovim drew last: not asked then.)
        wl = "winline(), "
        b = ["set nonu noru nosc", "set cole=%d" % rnd.choice([2, 2, 2, 3, 1]), "set cocu=" + cocu, "set so=%d" % rnd.choice([0, 0, 0, 2, 5])]
        if rnd.random() < 0.25:
            b.append("set nowrap")
        if rnd.random() < 0.15:
            b.append("set nu")
        if rnd.random() < 0.1:
            b.append("set cursorline")
        b += HELP2 + ["call setline(1, [%s])" % ", ".join(q(l) for l in lines), "let ns = nvim_create_namespace('t')"]
        if rnd.random() < 0.7:
            b.append("resize %d" % rnd.choice([5, 8, 10, 14, 20]))
        for _ in range(rnd.randint(1, 6)):
            r = rnd.randint(0, n - 1)
            o = ["'conceal_lines': ''", "'strict': v:false"]
            if rnd.random() < 0.5:
                er = min(n - 1, r + rnd.randint(0, 4))
                o.append("'end_row': %d" % er)
                o.append("'end_col': %d" % rnd.choice([0, 0, 1, 3]))
            if rnd.random() < 0.15:
                o.append("'hl_group': 'Todo'")
            b.append("call nvim_buf_set_extmark(0, ns, %d, %d, {%s})" % (r, rnd.choice([0, 0, 2]), ", ".join(o)))
        b += ["let g:r = []", "normal! gg", "redraw"]
        b.append("call add(g:r, [line('.'), line('w0'), line('w$'), %s0])" % wl)
        for _ in range(rnd.randint(1, 4)):
            b.append("silent! execute \"normal! %s\"" % rnd.choice(OPS))
            b.append("redraw")
            b.append("call add(g:r, [line('.'), col('.'), line('w0'), line('w$'), %swinsaveview().skipcol])" % wl)
        # (`redraw!`: after a jump Neovim sometimes leaves the rows below the top line empty until the next full redraw: a bug of its scrolling of
        # the screen with concealed lines, not copied.)
        b += ["echo g:r", "redraw!", "echo Win()"]
        cases.append("\n".join(b))
    return cases


def select_cases():
    """Select mode: `gh`, `gH`, `g CTRL-H`, `CTRL-G`, `CTRL-O`, typed text that replaces the area, Backspace and Delete, 'selectmode', and
    the mappings of Select mode."""
    rnd = random.Random(200)
    cases = []
    TEXTS = [["alpha beta gamma", "second line here", "third"], ["one two three four", "x", "", "日本語 text ünï", "tail end"], ["a b c d e f g h i j", "klm nop qrs", "tuv wxy z"], ["foo(bar, baz)", "  indented\ttab line", "last"]]
    STARTS = ["gh", "gH", "g\\<C-h>", "v", "V", "\\<C-v>", "vl", "gh\\<Right>", "gH\\<Down>", "vjl", "g\\<C-h>\\<Down>\\<Right>"]
    MOVES = ["\\<Right>", "\\<Left>", "\\<Down>", "\\<Up>", "\\<End>", "\\<Home>", "\\<C-o>w", "\\<C-o>$", "\\<C-o>j", "\\<C-o>0", "\\<C-o>e", "\\<C-o>G", "\\<C-o>gg", "\\<C-o>b", "\\<C-o>iw", "\\<C-o>ip", "\\<C-o>2l", "\\<C-o>%", "\\<C-o>o", "\\<C-g>", "\\<C-g>l", "\\<C-g>\\<C-g>", "gh", "gH", "g\\<C-h>", "\\<S-Right>", "\\<C-Right>"]
    ENDS = ["x", "ab", " ", "\\<CR>", "\\<BS>", "\\<Del>", "\\<C-h>", "\\<Esc>", "\\<C-o>d", "\\<C-o>y", "\\<C-o>c", "\\<C-o>U", "\\<C-o>~", "\\<C-o>\\<Esc>", "\\<C-o>x", "\\<C-o>p", "\\<C-o>>", "\\<C-o>J", "\\<C-o>r!", "d", "\\<C-g>x", "\\<C-g>d", "é", "日", "\\<M-x>", "\\<C-o>\\<C-o>d"]
    dump = "echo mode() mode(1) line('.') col('.') string(getpos('v')[1:2]) visualmode() string(getline(1, '$')) string(getreg('\"')) getregtype('\"')"
    for _ in range(420):
        b = ["set report=1000 nostartofline", "set selection=" + rnd.choice(["inclusive", "inclusive", "exclusive", "old"])]
        typed_cmd = rnd.random() < 0.15
        if typed_cmd:
            b.append("set selectmode=cmd")
        # 'keymodel' and 'selectmode' `key`: shifted cursor keys start a selection (Select mode with `key`), unshifted ones stop it.
        km = rnd.random() < 0.2
        if km:
            b.append("set keymodel=" + rnd.choice(["startsel", "startsel,stopsel", "stopsel"]))
            b.append("set selectmode=" + rnd.choice(["key", "key,cmd", ""]))
        b.append("call setline(1, %s)" % q_list(rnd.choice(TEXTS)))
        if rnd.random() < 0.15:
            b += [rnd.choice(["smap z X", "snoremap z <Right>", "vmap z <Esc>", "xmap z y", "smap a <BS>", "vnoremap a <Del>", "smap <C-j> <Right>", "smap x <Cmd>let g:m = mode()<CR>"])]
        # (ModeChanged: the modes `n:s`, `v:s`, `s:v`... Select mode goes through.)
        events = rnd.random() < 0.3
        if events:
            b += ["let g:mc = []", "autocmd ModeChanged * call add(g:mc, v:event.old_mode . '>' . v:event.new_mode)"]
        b.append("normal! gg")
        for _ in range(rnd.randint(0, 3)):
            b.append("execute \"normal! %s\"" % rnd.choice(["w", "l", "j", "$", "2w", "jl", "e"]))
        start = rnd.choice(STARTS)
        if km:
            start = rnd.choice(["\\<S-Right>", "\\<S-Left>", "\\<S-Down>", "\\<S-Up>", "\\<S-End>", "\\<S-Home>", "\\<C-S-Right>", "\\<C-S-Left>", "\\<S-PageDown>", "\\<Right>", "\\<Down>", "v"])
            b.append("call feedkeys(\"%s\", 'xt')" % start)
        elif typed_cmd and start in ("v", "V", "\\<C-v>", "vl", "vjl"):
            b.append("call feedkeys(\"%s\", 'xt')" % start)
        else:
            b.append("execute \"normal! %s\"" % start)
        b.append(dump)
        for _ in range(rnd.randint(0, 3)):
            if km:
                b.append("call feedkeys(\"%s\", 'xt')" % rnd.choice(["\\<S-Right>", "\\<S-Left>", "\\<Down>", "\\<Up>", "\\<S-Down>", "\\<End>", "\\<C-Right>", "\\<S-End>", "\\<Home>", "\\<C-S-Right>", "\\<C-o>w", "x", "\\<Esc>"]))
                b.append(dump)
                continue
            b.append("if mode() !=# 'n' | execute \"normal! %s\" | endif" % rnd.choice(MOVES))
            b.append(dump)
        b.append("if mode() !=# 'n' | execute \"normal! %s\" | endif" % rnd.choice(ENDS))
        b.append(dump)
        b.append("echo exists('g:m') ? g:m : ''")
        if events:
            b.append("echo string(g:mc)")
        cases.append("\n".join(b))
    return cases


def virttext_cases():
    """Virtual text of extmarks: the arguments and the details they give back, and the rows they are drawn in."""
    rnd = random.Random(210)
    cases = []
    G = ["Todo", "Search", "Visual", "Comment", "Directory", "Error", "NonText"]
    def chunks(n):
        out = []
        for _ in range(n):
            t = rnd.choice(["x", "XY", "abc", "日本", "a\\tb", "→→", "·", "long text here", "", "é", " ", "ZZZZZZ"])
            r = rnd.random()
            if r < 0.5:
                out.append("[%s, %s]" % (q(t), q(rnd.choice(G))))
            elif r < 0.62:
                out.append("[%s, [%s, %s]]" % (q(t), q(rnd.choice(G)), q(rnd.choice(G))))
            elif r < 0.7:
                out.append("[%s, %d]" % (q(t), rnd.randint(0, 12)))
            else:
                out.append("[%s]" % q(t))
        return "[" + ", ".join(out) + "]"
    # the arguments
    for _ in range(160):
        b = ["set report=1000", "call setline(1, ['alpha beta', 'second line', ''])"] + CANON + ["let g:ns = nvim_create_namespace('t')"]
        for _ in range(rnd.randint(1, 4)):
            o = []
            if rnd.random() < 0.9:
                o.append("'virt_text': " + (chunks(rnd.randint(0, 3)) if rnd.random() < 0.9 else rnd.choice(["'x'", "[1]", "[[]]", "[[1]]", "[['a', 'b', 'c']]", "[['a', v:true]]", "{}"])))
            if rnd.random() < 0.5:
                o.append("'virt_text_pos': " + q(rnd.choice(["eol", "eol_right_align", "inline", "overlay", "right_align", "bad"])))
            if rnd.random() < 0.15:
                o.append("'virt_text_win_col': %d" % rnd.randint(-2, 12))
            if rnd.random() < 0.3:
                o.append("'hl_mode': " + q(rnd.choice(["replace", "combine", "blend", "bad"])))
            if rnd.random() < 0.15:
                o.append("'virt_text_hide': v:true")
            if rnd.random() < 0.15:
                o.append("'virt_text_repeat_linebreak': v:true")
            if rnd.random() < 0.3:
                o.append("'priority': %d" % rnd.choice([1, 100, 4096, 5000]))
            if rnd.random() < 0.2:
                o.append("'hl_group': " + q(rnd.choice(G)))
            if rnd.random() < 0.2:
                o.append("'end_col': %d" % rnd.randint(0, 8))
            b.append("echo Try({-> nvim_buf_set_extmark(0, g:ns, %d, %d, {%s})})" % (rnd.randint(0, 2), rnd.randint(0, 9), ", ".join(o)))
        b.append("echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))")
        b.append("echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': %s}))" % q(rnd.choice(["virt_text", "highlight", "virt_lines"])))
        cases.append("\n".join(b))
    # the rows
    LINES = ["alpha beta", "x", "", "alpha beta gamma delta epsilon zeta eta theta", "日本語 text ünï with wide", "tab\there\tx", "a" * 20, "b" * 19, "c" * 18, "d" * 40, "  indented line"]
    POS = ["eol", "eol", "eol_right_align", "overlay", "right_align", "win_col", "eol"]
    for _ in range(420):
        w = rnd.choice([None, 40, 30, 20, 12])
        lines = rnd.sample(LINES, rnd.randint(1, 4))
        opts = ["set nonu noru nosc"]
        if rnd.random() < 0.25:
            opts.append("set nu")
        if rnd.random() < 0.15:
            opts.append("set nowrap")
        if rnd.random() < 0.12:
            opts.append("set list")
        if rnd.random() < 0.12:
            opts.append("set cul")
        # (A 'showbreak' under the range of a mark with a group: Neovim combines the group into it, which rim does not yet.)
        sbr_ok = rnd.random() < 0.1
        if rnd.random() < 0.1:
            opts.append("set bri")
        if rnd.random() < 0.08:
            opts.append("set lbr")
        # (A buffer that is one empty line shows the intro screen in Neovim.)
        if lines == [""]:
            lines = ["", "x"]
        b = opts + HELP2 + ["call setline(1, [%s])" % ", ".join(q(l) for l in lines)]
        if w:
            b += ["vsplit", "vertical resize %d" % w]
        b.append("let ns = nvim_create_namespace('t')")
        has_group = False
        for _ in range(rnd.randint(1, 4)):
            row = rnd.randint(0, len(lines) - 1)
            bounds = [len(lines[row][:i].encode()) for i in range(len(lines[row]) + 1)]
            col = rnd.choice(bounds)
            pos = rnd.choice(POS)
            o = ["'virt_text': " + chunks(rnd.randint(1, 3)), "'virt_text_pos': " + q(pos) if pos != "win_col" else "'virt_text_win_col': %d" % rnd.randint(0, 25), "'strict': v:false"]
            if rnd.random() < 0.3:
                o.append("'hl_mode': " + q(rnd.choice(["combine", "replace"])))
            if rnd.random() < 0.15:
                o.append("'virt_text_repeat_linebreak': v:true")
            if rnd.random() < 0.3:
                o.append("'priority': %d" % rnd.choice([10, 4096, 5000]))
            if rnd.random() < 0.25:
                o.append("'hl_group': " + q(rnd.choice(G)))
                o.append("'end_col': %d" % rnd.choice([b for b in bounds if b >= col] or [col]))
            b.append("call nvim_buf_set_extmark(0, ns, %d, %d, {%s})" % (row, col, ", ".join(o)))
        if sbr_ok:
            b.insert(1, "set sbr=>>")
        if rnd.random() < 0.2:
            b.append("call matchadd('Search', 'a')")
        b += ["let g:r = []", "normal! gg0"]
        for _ in range(rnd.randint(0, 2)):
            b.append("call cursor(%d, %d)" % (rnd.randint(1, len(lines)), rnd.choice([1, 3, 9, 20])))
            b.append("call add(g:r, Where())")
        b += ["let g:d = Win()", "echo g:r", "echo g:d"]
        cases.append("\n".join(b))
    # `overlay` text over a char the window does not show ('nowrap' scrolled, 'smoothscroll'), with and without `virt_text_hide`
    rnd = random.Random(211)
    HLINES = ["alpha beta gamma delta epsilon zeta eta theta iota", "日本語 text ünï with wide chars 日本 again", "tab\there\tx\tmore\ttabs", "d" * 60, "short"]
    for _ in range(120):
        smooth = rnd.random() < 0.4
        lines = rnd.sample(HLINES, rnd.randint(1, 3))
        b = ["set nonu noru nosc"] + (["set nu"] if rnd.random() < 0.25 else []) + (["set list"] if rnd.random() < 0.15 else [])
        b += (["set smoothscroll"] if smooth else ["set nowrap"]) + HELP2 + ["call setline(1, [%s])" % ", ".join(q(l) for l in lines)]
        b += ["vsplit", "vertical resize %d" % rnd.choice([12, 16, 20])]
        b.append("let ns = nvim_create_namespace('t')")
        for _ in range(rnd.randint(1, 4)):
            row = rnd.randint(0, len(lines) - 1)
            col = rnd.choice([len(lines[row][:i].encode()) for i in range(len(lines[row]) + 1)])
            o = ["'virt_text': " + chunks(rnd.randint(1, 2)), "'virt_text_pos': 'overlay'", "'strict': v:false"]
            if rnd.random() < 0.6:
                o.append("'virt_text_hide': v:true")
            if rnd.random() < 0.2:
                o.append("'hl_mode': 'combine'")
            b.append("call nvim_buf_set_extmark(0, ns, %d, %d, {%s})" % (row, col, ", ".join(o)))
        if smooth:
            b += ["normal! gg0", "execute \"normal! %d\\<C-E>\"" % rnd.randint(1, 3)]
        else:
            b += ["call cursor(%d, %d)" % (rnd.randint(1, len(lines)), rnd.randint(1, 50)), "normal! %s" % rnd.choice(["zs", "ze", "3zl", "zh"])]
        b += ["let g:d = Win()", "echo g:d"]
        cases.append("\n".join(b))
    # `hl_mode` `blend`: groups with `blend` over text, matches, 'cursorline' and other groups
    rnd = random.Random(212)
    BG = ["hi VbA guifg=#ffcc00 guibg=#203040 ctermfg=3 ctermbg=4 blend=40", "hi VbB guibg=#802020 ctermbg=1 blend=100", "hi VbC guifg=#10e010 blend=70 gui=bold",
          "hi VbD guifg=#e0e0e0 guibg=#000080 ctermfg=7 ctermbg=17 blend=0", "hi VbE guibg=#406040 blend=20 gui=underline guisp=#ff0000"]
    BGROUPS = ["VbA", "VbB", "VbC", "VbD", "VbE", "Todo", "Search"]
    BLINES = ["alpha beta gamma delta", "日本語 text ünï wide", "tab\there\tx", "d" * 30, "  indented line", ""]
    for _ in range(120):
        lines = rnd.sample(BLINES, rnd.randint(1, 3))
        if lines == [""]:
            lines = ["", "x"]
        b = ["set nonu noru nosc"] + (["set tgc"] if rnd.random() < 0.6 else []) + (["set cul"] if rnd.random() < 0.2 else []) + (["set nu"] if rnd.random() < 0.2 else [])
        b += BG + HELP2 + ["call setline(1, [%s])" % ", ".join(q(l) for l in lines)]
        b += ["vsplit", "vertical resize %d" % rnd.choice([20, 30])]
        b.append("let ns = nvim_create_namespace('t')")
        for _ in range(rnd.randint(1, 4)):
            row = rnd.randint(0, len(lines) - 1)
            col = rnd.choice([len(lines[row][:i].encode()) for i in range(len(lines[row]) + 1)])
            cs = []
            for _ in range(rnd.randint(1, 3)):
                t = rnd.choice(["x", "  ", "abc", "a b", "日本", " ", "a\\tb", "ZZZZ"])
                cs.append("[%s, %s]" % (q(t), q(rnd.choice(BGROUPS))) if rnd.random() < 0.85 else "[%s]" % q(t))
            pos = rnd.choice(["overlay", "overlay", "eol", "right_align", "win_col"])
            o = ["'virt_text': [%s]" % ", ".join(cs), "'virt_text_pos': " + q(pos) if pos != "win_col" else "'virt_text_win_col': %d" % rnd.randint(0, 20), "'strict': v:false"]
            o.append("'hl_mode': " + q(rnd.choice(["blend", "blend", "blend", "combine", "replace"])))
            if rnd.random() < 0.3:
                o.append("'hl_group': " + q(rnd.choice(BGROUPS)))
                o.append("'end_col': %d" % len(lines[row].encode()))
            if rnd.random() < 0.3:
                o.append("'priority': %d" % rnd.choice([10, 4096, 5000]))
            b.append("call nvim_buf_set_extmark(0, ns, %d, %d, {%s})" % (row, col, ", ".join(o)))
        if rnd.random() < 0.25:
            b.append("call matchadd('Search', 'a')")
        b += ["call cursor(%d, 1)" % rnd.randint(1, len(lines)), "let g:d = Win()", "echo g:d"]
        cases.append("\n".join(b))
    return cases


def virtinline_cases():
    """Inline virtual text of extmarks: the cells they take in a line (rows, cursor columns, motions, wrapping) in Neovim.

    (No wide glyph in the chunks: Neovim draws one that starts in the last cell of a row as `>` and moves it to the next row, which its own
    cell counts (`charsize_regular`, the cursor) do not do. Wide text of the line itself is in the cases.)"""
    rnd = random.Random(230)
    cases = []
    G = ["Todo", "Search", "Visual", "Comment", "Directory", "Error", "NonText"]
    def chunks(n):
        out = []
        for _ in range(n):
            t = rnd.choice(["x", "XY", "abc", "→→", "·", "long text here", "é", " ", "ZZZZZZ", "a\\tb"])
            r = rnd.random()
            if r < 0.5:
                out.append("[%s, %s]" % (q(t), q(rnd.choice(G))))
            elif r < 0.62:
                out.append("[%s, [%s, %s]]" % (q(t), q(rnd.choice(G)), q(rnd.choice(G))))
            else:
                out.append("[%s]" % q(t))
        return "[" + ", ".join(out) + "]"
    LINES = ["alpha beta", "x", "alpha beta gamma delta epsilon zeta eta theta", "日本語 text ünï with wide", "tab\there\tx", "a" * 20, "b" * 19, "d" * 40, "  indented line", "ab cd ef gh"]
    OPS = ["l", "h", "$", "0", "^", "w", "e", "b", "gj", "gk", "j", "k", "2l", "3h", "g$", "g0", "gm", "A", "I", "~", "r!", "G", "gg", "lllll", "$h", "v$", "vl", "ix", "ihello", "xp", "\\<C-v>jl", "\\<C-v>$j", "\\<C-v>jlld"]
    for _ in range(420):
        w = rnd.choice([None, 40, 30, 20, 12])
        lines = rnd.sample(LINES, rnd.randint(1, 3))
        opts = ["set nonu noru nosc nosmd"]
        if rnd.random() < 0.25:
            opts.append("set nu")
        if rnd.random() < 0.15:
            opts.append("set nowrap")
        if rnd.random() < 0.12:
            opts.append("set list")
        if rnd.random() < 0.12:
            opts.append("set cul")
        if rnd.random() < 0.1:
            opts.append("set bri")
        if rnd.random() < 0.08:
            opts.append("set lbr")
        sbr_on = rnd.random() < 0.08
        if sbr_on:
            opts.append("set sbr=>>")
        if lines == [""]:
            lines = ["", "x"]
        b = opts + HELP2 + ["call setline(1, [%s])" % ", ".join(q(l) for l in lines)]
        if w:
            b += ["vsplit", "vertical resize %d" % w]
        b.append("let ns = nvim_create_namespace('t')")
        for _ in range(rnd.randint(1, 3)):
            row = rnd.randint(0, len(lines) - 1)
            bounds = [len(lines[row][:i].encode()) for i in range(len(lines[row]) + 1)]
            col = rnd.choice(bounds)
            o = ["'virt_text': " + chunks(rnd.randint(1, 2)), "'virt_text_pos': 'inline'", "'strict': v:false"]
            if rnd.random() < 0.3:
                o.append("'hl_mode': " + q(rnd.choice(["combine", "replace"])))
            if rnd.random() < 0.3:
                o.append("'priority': %d" % rnd.choice([10, 4096, 5000]))
            if rnd.random() < 0.2:
                o.append("'right_gravity': v:false")
            if rnd.random() < 0.15:
                o.append("'hl_group': " + q(rnd.choice(G)))
                o.append("'end_col': %d" % rnd.choice([b for b in bounds if b >= col] or [col]))
            b.append("call nvim_buf_set_extmark(0, ns, %d, %d, {%s})" % (row, col, ", ".join(o)))
        if rnd.random() < 0.15:
            b.append("call matchadd('Search', 'a')")
        b += ["let g:r = []", "normal! gg0"]
        for _ in range(rnd.randint(1, 3)):
            roll = rnd.random()
            if roll < 0.4:
                b.append("call cursor(%d, %d)" % (rnd.randint(1, len(lines)), rnd.choice([1, 2, 3, 4, 6, 9, 15, 20])))
            else:
                b.append('silent! execute "normal! %s"' % rnd.choice(OPS))
            b.append("redraw!")
            b.append("call add(g:r, Where() + [line('w0'), line('w$'), getcurpos()[4], mode()])")
            b.append("silent! execute \"normal! \\<Esc>\"")
        # (`redraw!`: after the Visual area ends `:redraw` leaves the rows it did not have to redraw as the Visual frame drew them, a stale frame of Neovim.)
        b += ["redraw!", "let g:d = Win()", "echo g:r", "echo g:d"]
        cases.append("\n".join(b))
    return cases


def virtlines_cases():
    """Virtual lines of extmarks: the rows they add above and below lines, in windows where everything fits, and with a cursor that moves."""
    rnd = random.Random(220)
    cases = []
    G = ["Todo", "Search", "Visual", "Comment", "Directory", "Error", "NonText"]
    def vlines(n):
        out = []
        for _ in range(n):
            ch = []
            for _ in range(rnd.randint(1, 3)):
                t = rnd.choice(["V", "XY", "abc", "日本", "a\\tb", "→→", "long virtual line here", "é", " ", "ZZZZZZZZZZZZZZZZZZZZZZZZ"])
                r = rnd.random()
                ch.append("[%s, %s]" % (q(t), q(rnd.choice(G))) if r < 0.5 else "[%s]" % q(t))
            out.append("[" + ", ".join(ch) + "]")
        return "[" + ", ".join(out) + "]"
    for _ in range(160):
        b = ["set report=1000", "call setline(1, ['alpha beta', 'second line', '', 'last'])"] + CANON + ["let g:ns = nvim_create_namespace('t')"]
        for _ in range(rnd.randint(1, 3)):
            o = ["'virt_lines': " + (vlines(rnd.randint(0, 3)) if rnd.random() < 0.9 else rnd.choice(["'x'", "[1]", "[['x']]", "{}"]))]
            if rnd.random() < 0.4:
                o.append("'virt_lines_above': v:true")
            if rnd.random() < 0.3:
                o.append("'virt_lines_leftcol': v:true")
            if rnd.random() < 0.3:
                o.append("'virt_lines_overflow': " + q(rnd.choice(["scroll", "trunc", "bad"])))
            if rnd.random() < 0.3:
                o.append("'priority': %d" % rnd.choice([1, 100, 4096]))
            if rnd.random() < 0.2:
                o.append("'virt_text': [['t']]")
            b.append("echo Try({-> nvim_buf_set_extmark(0, g:ns, %d, %d, {%s})})" % (rnd.randint(0, 4), rnd.randint(0, 5), ", ".join(o)))
        b.append("echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true}))")
        b.append("echo Canon(nvim_buf_get_extmarks(0, -1, 0, -1, {'details': v:true, 'hl_name': v:false, 'type': 'virt_lines'}))")
        cases.append("\n".join(b))
    LINES = ["alpha beta", "x", "", "alpha beta gamma delta epsilon zeta eta theta", "tab\there\tx", "日本語 text", "  indented"]
    for _ in range(420):
        w = rnd.choice([None, 40, 30, 20, 12])
        lines = rnd.sample(LINES, rnd.randint(2, 5))
        opts = ["set nonu noru nosc"]
        if rnd.random() < 0.25:
            opts.append("set nu")
        if rnd.random() < 0.15:
            opts.append("set nowrap")
        if rnd.random() < 0.12:
            opts.append("set cul")
        h = rnd.choice([None, 14, 10, 7, 6, 5, 5, 8])
        b = opts + HELP2 + ["call setline(1, [%s])" % ", ".join(q(l) for l in lines)]
        if w:
            b += ["vsplit", "vertical resize %d" % w]
        if h:
            b.append("resize %d" % h)
        b.append("let ns = nvim_create_namespace('t')")
        for _ in range(rnd.randint(1, 4)):
            row = rnd.randint(0, len(lines) - 1)
            o = ["'virt_lines': " + vlines(rnd.randint(1, 3)), "'strict': v:false"]
            if rnd.random() < 0.4:
                o.append("'virt_lines_above': v:true")
            if rnd.random() < 0.3:
                o.append("'virt_lines_leftcol': v:true")
            if rnd.random() < 0.2:
                o.append("'virt_lines_overflow': 'scroll'")
            b.append("call nvim_buf_set_extmark(0, ns, %d, 0, {%s})" % (row, ", ".join(o)))
        b += ["let g:r = []", "normal! gg0"]
        for _ in range(rnd.randint(0, 3)):
            b.append("call cursor(%d, %d)" % (rnd.randint(1, len(lines)), rnd.choice([1, 3, 9])))
            b.append("call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])")
        # scrolling: the top line moves through the filler rows
        SC = ["j", "k", "G", "gg", "H", "M", "L", "zt", "zz", "zb", r"\<C-e>", r"\<C-y>", r"3\<C-e>", r"2\<C-y>", r"\<C-d>", r"\<C-u>", r"\<C-f>", r"\<C-b>", "2j", "3k", "4G"]
        for _ in range(rnd.randint(0, 3)):
            b.append('silent! execute "normal! %s"' % rnd.choice(SC))
            b.append("redraw")
            b.append("call add(g:r, Where() + [line('w0'), line('w$'), winsaveview().topfill])")
        b += ["let g:d = Win()", "echo g:r", "echo g:d"]
        cases.append("\n".join(b))
    return cases


def tshl_cases():
    """A search match, a window match (`:match`, `matchadd()`) and 'cursorline' over the colors of a tree-sitter grammar: Neovim combines
    the syntax attribute under the match (`hl_combine_attr`), a group with only a background or an underline keeps the syntax foreground.
    The Lua grammar of Neovim with the query of `cases/tshl.scm`, the same file rim is given."""
    cases = []
    POOL = [
        'local x = "hello world" -- a comment',
        "print('a', 42, y)",
        "-- only a comment",
        "return { name = \"n\", n = 3 }",
        "if x == 10 then y = 'z' end",
        "for i = 1, 100 do print(i) end",
        "local f = function(a, b) return a .. \"-\" .. b end",
        "x = x + 1",
    ]
    GROUPS = ["ctermbg=4 guibg=Blue", "cterm=underline gui=underline", "ctermfg=1 guifg=Red", "ctermbg=4 guibg=Blue cterm=bold gui=bold",
              "guibg=Blue", "cterm=reverse gui=reverse", "ctermfg=1 ctermbg=2 guifg=Red guibg=Green"]
    PATS = ["o", "l", "a", "local", "1", "end", "\\<x\\>", "[\"']", "--.*", "n"]
    # Then the same with a Visual area (`hl_combine_attr(syntax_attr, area_attr)`), from a seed of its own: the cases above stay as they were.
    # And the `hl_group` of extmarks, under a Visual area or not, with the syntax or without it (`Style::DecorUnder`, `Style::DecorVisual`).
    # And captures over each other, some with a `priority` (`(#set! priority 90)`): `decor_redraw_col` combines them by priority, then in
    # the order of the query (the `@tshl.*` captures of `cases/tshl.scm`, which have no group in the cases above).
    # And marks with priorities between those of the captures (seed 254): `priority_internal` puts a capture over a mark of its priority.
    TSHL = ["call", "name", "low", "high", "cap", "bin", "left"]
    for seed, n, visual, marks in [(250, 200, False, False), (251, 100, True, False), (252, 150, True, True), (253, 150, True, False), (254, 150, False, True)]:
        rnd = random.Random(seed)
        for _ in range(n):
            # ('termguicolors': the colors of the syntax are in the plane drawn only, see `Style::Syntax`.)
            opts = ["set nonu noru nosc nosmd tgc"]
            for o, pr in [("set nu", 0.2), ("set cul", 0.35), ("set list", 0.1)]:
                if rnd.random() < pr:
                    opts.append(o)
            lines = rnd.sample(POOL, rnd.randint(1, 5))
            ft = [] if marks and rnd.random() < 0.25 else ["set ft=lua"]
            b = list(opts) + ft + HELP2 + ["call setline(1, [%s])" % ", ".join(q(l) for l in lines)]
            if seed in (253, 254):
                for c in rnd.sample(TSHL, rnd.randint(2, 5)):
                    b.append("hi @tshl.%s %s" % (c, rnd.choice(GROUPS + ["cterm=bold gui=bold", "cterm=italic gui=italic"])))
            if marks:
                b.append("let g:ns = nvim_create_namespace('t')")
                for _ in range(rnd.randint(1, 3)):
                    r = rnd.randrange(len(lines))
                    c = rnd.randint(0, 8)
                    o = ["'end_col': %d" % min(len(lines[r].encode()), c + rnd.randint(1, 12)), "'hl_group': '%s'" % rnd.choice(["H1", "H2", "Search", "Todo"])]
                    if seed == 254 and rnd.random() < 0.85:
                        o.append("'priority': %d" % rnd.choice([79, 80, 85, 90, 95, 100, 101, 110, 120, 121, 130]))
                    elif rnd.random() < 0.3:
                        o.append("'priority': %d" % rnd.choice([0, 10, 100, 4096, 5000]))
                    b.append("silent! call nvim_buf_set_extmark(0, g:ns, %d, %d, {%s})" % (r, min(c, len(lines[r].encode())), ", ".join(o)))
                b.append("hi H1 " + rnd.choice(GROUPS))
                b.append("hi H2 " + rnd.choice(GROUPS))
            if rnd.random() < 0.4:
                b.append("hi clear Search | hi Search " + rnd.choice(GROUPS))
            if rnd.random() < 0.3:
                b.append("hi CurSearch " + rnd.choice(GROUPS))
            if rnd.random() < 0.7:
                b.append("set hls | let @/ = %s" % q(rnd.choice(PATS)))
            if rnd.random() < 0.6:
                b.append("hi M1 " + rnd.choice(GROUPS))
                b.append(rnd.choice(["match M1 /%s/" % rnd.choice(PATS), "call matchadd('M1', %s, %d)" % (q(rnd.choice(PATS)), rnd.choice([-1, 0, 10, 20]))]))
            if rnd.random() < 0.3:
                b.append("hi M2 " + rnd.choice(GROUPS))
                b.append("2match M2 /%s/" % rnd.choice(PATS))
            b.append("call cursor(%d, %d)" % (rnd.randint(1, len(lines)), rnd.choice([1, 2, 5, 12, 20])))
            if visual and (not marks or rnd.random() < 0.7) and (seed != 253 or rnd.random() < 0.4):
                v = rnd.choice(["", "", "ctermbg=4 guibg=Blue", "cterm=reverse gui=reverse", "ctermfg=1 guifg=Red"])
                if v:
                    b.append("hi clear Visual | hi Visual " + v)
                b.append("call feedkeys(%s, 'xt')" % q(rnd.choice(["v", "vl", "v3l", "vj", "V", "vje", "\\<C-v>jl", "ve"])))
            b += ["redraw!", "let g:d = Win()", "echo g:d"]
            cases.append("\n".join(b))
    return cases


def tsinject_cases():
    """The colors of an injected layer over those of its parent: Lua strings hold Lua (`cases/tsinject.injections.scm`), with captures of
    other priorities in the parent and in the layer (`cases/tsinject.scm`) and extmarks of priorities between them. `decor_redraw_col`
    sorts the ranges of the highlighter by `priority_internal`: `priority << 16` and the tree (1 the main one, the injected layers after
    it), a mark of the buffer 0."""
    cases = []
    POOL = [
        'local s = "x = 1 + y"',
        "f('return z')",
        'local t = { "if a then b = 2 end", 3 }',
        "x = 'n + 10' .. y",
        'print("local v = w")',
        "y = 42",
    ]
    GROUPS = ["ctermbg=4 guibg=Blue", "cterm=underline gui=underline", "ctermfg=1 guifg=Red", "ctermbg=4 guibg=Blue cterm=bold gui=bold",
              "ctermfg=2 guifg=Green", "cterm=reverse gui=reverse", "ctermfg=1 ctermbg=2 guifg=Red guibg=Green"]
    CAPS = ["string", "number", "variable", "keyword", "tshl.low", "tshl.high", "tshl.str", "tshl.bin"]
    # The second seed has `nocombine` groups too (`HL_NOCOMBINE`: their attributes take the place of those under them).
    NOCOMB = ["cterm=nocombine,underline gui=nocombine,underline", "cterm=nocombine gui=nocombine ctermfg=3 guifg=Yellow", "cterm=nocombine,italic gui=nocombine,italic ctermbg=5 guibg=Magenta"]
    for seed, count, extra in [(260, 150, []), (261, 40, NOCOMB)]:
        rnd = random.Random(seed)
        groups = GROUPS + extra
        for _ in range(count):
            lines = rnd.sample(POOL, rnd.randint(1, 4))
            b = ["set nonu noru nosc nosmd tgc", "set ft=lua"] + HELP2 + ["call setline(1, [%s])" % ", ".join(q(l) for l in lines)]
            for c in rnd.sample(CAPS, rnd.randint(3, len(CAPS))):
                b.append("hi @%s %s" % (c, rnd.choice(groups + ["cterm=bold gui=bold", "cterm=italic gui=italic"])))
            if rnd.random() < 0.6:
                b.append("let g:ns = nvim_create_namespace('t')")
                for _ in range(rnd.randint(1, 3)):
                    r = rnd.randrange(len(lines))
                    c = rnd.randint(0, 10)
                    o = ["'end_col': %d" % min(len(lines[r].encode()), c + rnd.randint(1, 12)), "'hl_group': '%s'" % rnd.choice(["H1", "H2"])]
                    if rnd.random() < 0.85:
                        o.append("'priority': %d" % rnd.choice([85, 90, 95, 100, 105, 110, 115, 120, 125]))
                    b.append("silent! call nvim_buf_set_extmark(0, g:ns, %d, %d, {%s})" % (r, min(c, len(lines[r].encode())), ", ".join(o)))
                b.append("hi H1 " + rnd.choice(groups))
                b.append("hi H2 " + rnd.choice(groups))
            b += ["redraw!", "let g:d = Win()", "echo g:d"]
            cases.append("\n".join(b))
    return cases


if __name__ == "__main__":
    mode = sys.argv[1] if len(sys.argv) > 1 else ""
    fn = {"showbreak": showbreak, "rightleft": rightleft, "listchars": listchars_cases, "display": display_cases, "linebreak": linebreak_cases, "arabic": arabic_cases, "conceal": conceal_cases, "extmark": extmark_cases, "conceallines": conceallines_cases, "select": select_cases, "virttext": virttext_cases, "virtlines": virtlines_cases, "virtinline": virtinline_cases, "tsconceal": tsconceal_cases, "tshl": tshl_cases, "tsinject": tsinject_cases}[mode]
    sys.stdout.write('\n"---\n'.join(fn()) + "\n")
