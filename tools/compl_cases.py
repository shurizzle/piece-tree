#!/usr/bin/env python3
"""Writes the cases of the `compl` corpus (Insert mode completion with Ctrl+N and Ctrl+P) to stdout.

Usage: python3 -I tools/compl_cases.py [multi|pum|builtins|screen|ctrlx|funcs|cptfunc|dict|cotopts|scan|preview|popup] > crates/rim/src/editor/script/cases/{compl,compl2,compl3,compl4,compl5,compl6,compl7,compl8,compl9,compl10,compl11,compl12,compl13}.vim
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
def multi():
    """The corpus `compl2`: the other sources of 'complete' (`w`, `b`, `u`, `U`) over other windows, buffers and files."""
    import random as rnd_mod
    random = rnd_mod.Random(11)
    N, P, E, Y, BS, CR = r"\<C-N>", r"\<C-P>", r"\<C-E>", r"\<C-Y>", r"\<BS>", r"\<CR>"
    setups = {
     # name: (lines to run before the text of the current buffer is set)
     "hidden": ["call setline(1, ['alpha beta alp', 'al'])", "hide enew", "call setline(1, ['alpine alps alfa', 'also all'])", "hide enew", "call setline(1, ['alder', 'alphabet'])", "buffer 1"],
     "split": ["call setline(1, ['alpha beta alp', 'al'])", "vsplit", "enew", "call setline(1, ['alpine alps alfa', 'also all'])", "split", "enew", "call setline(1, ['alder', 'alphabet'])", "wincmd t"],
     "file": ["call setline(1, ['alpha beta alp', 'al'])", "let g:f = 'f1.txt'", "call writefile(['alpine alps', 'also all alfa', 'alpine'], g:f)", "execute 'badd' g:f"],
     "files": ["call setline(1, ['alpha beta alp', 'al'])", "let g:f = 'f1.txt'", "let g:g = 'f2.txt'", "call writefile(['alpine alps', 'also all alfa'], g:f)", "call writefile(['alder alpine', 'alpha'], g:g)", "execute 'badd' g:f", "execute 'badd' g:g"],
     "unloaded": ["call setline(1, ['alpha beta alp', 'al'])", "let g:f = 'f1.txt'", "call writefile(['alpine alps', 'also all alfa'], g:f)", "execute 'edit' g:f", "bunload", "buffer 1"],
     "unlisted": ["call setline(1, ['alpha beta alp', 'al'])", "enew", "call setline(1, ['alpine unlisted'])", "setlocal nobuflisted", "buffer 1"],
     "mixed": ["call setline(1, ['alpha beta alp', 'al'])", "let g:f = 'f1.txt'", "call writefile(['alpine file', 'also fileall'], g:f)", "execute 'badd' g:f", "hide enew", "call setline(1, ['alder hidden', 'alsoho'])", "split", "enew", "call setline(1, ['alfa window'])", "wincmd p", "buffer 1"],
     "dash": ["call setline(1, ['alpha beta alp', 'al'])", "hide enew", "call setline(1, ['al-pine al-so', 'alder'])", "setlocal iskeyword+=-", "buffer 1"],
     "case": ["call setline(1, ['alpha beta alp', 'Al'])", "hide enew", "call setline(1, ['ALPINE Alps alfa', 'AL'])", "buffer 1"],
     "jp": ["call setline(1, ['日本語 abc', '日'])", "hide enew", "call setline(1, ['日本テスト 日本語です'])", "buffer 1"],
    }
    cpts = [".", "w", "b", "u", "U", ".,w", ".,b", ".,u", "b,.", "u,b,.", "w,b,u,.", ".,w,b,u,t", "w,.", "b,u", ".,b,u,U", "t", "k,.", ".,w^2"]
    opts = ["", "set ic", "set ic scs", "set ic inf", "set cot=menuone", "set cot=longest", "set cot=noinsert", "set cot=noselect"]
    seqs = [N, P, N+N, P+P, N+N+N, P+P+P, N+N+N+N, N+N+N+N+N+N, P+P+P+P+P+P, N+P, P+N, N+N+E, N+Y, N+BS, "x", N+"x", N+N+N+N+N+N+N+N]
    cases = []
    def case(setup, cpt, opt, keys, last="al"):
        lines = list(setups[setup])
        cases.append("\n".join([
            opt if opt else '" none',
            "set cpt=" + cpt,
            "set hidden",
        ] + lines + [
            "normal! G$",
            ('call' if 'noshowmode' in opt else 'silent call') + ' feedkeys("A%s\\<Esc>", \'xt\')' % keys,
            "echo string(getline(1,'$')) line('.') col('.') bufnr('%') winnr()",
            "call append(line('$'), 'ZZ')",
            "normal! G$.",
            "echo string(getline(1,'$')) line('.') col('.')",
        ]))
    for st in setups:
        for cpt in cpts:
            for sq in random.sample(seqs, 6):
                case(st, cpt, "", sq)
    for _ in range(500):
        st = random.choice(list(setups)); cpt = random.choice(cpts); opt = random.choice(opts)
        sq = random.choice(seqs)
        case(st, cpt, opt, sq)
    # The messages after the mode name and the name of the file a match comes from: what `msg()` writes is in a redirection.
    for _ in range(300):
        st = random.choice(list(setups)); cpt = random.choice(cpts); opt = random.choice(opts)
        sq = random.choice(seqs)
        case(st, cpt, ("set noshowmode | " + opt) if opt else "set noshowmode", sq)
    return cases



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


# The messages after the mode name are shown by `msg()` when 'showmode' is off: they are in what a redirection gets.
rnd = random.Random(23)
for k in range(300):
    b = rnd.choice(list(bufs))
    sq = "".join(rnd.choice([N, P, N, P, BS, "o", "a", " ", E, Y]) for _ in range(rnd.randint(1, 5)))
    lines = bufs[b]
    opt = rnd.choice(["", "set ic", "set cot=menuone", "set cot=longest", "set cot=noinsert", "set cot="])
    cases.append("\n".join(["set noshowmode", opt if opt else '" none', "call setline(1, %s)" % ("[" + ", ".join("'" + l.replace("'", "''") + "'" for l in lines) + "]"), "normal! G$", 'call feedkeys("A%s\\<Esc>", \'xt\')' % sq, "echo string(getline(1,'$')) line('.') col('.')"]))



def pum():
    """The corpus `compl3`: where the pop-up menu goes (`pum_getpos()`, `CompleteChanged`) for text of many shapes and windows."""
    import random as rmod
    rnd = rmod.Random(31)
    N, P, E, Y, BS, CR = r"\<C-N>", r"\<C-P>", r"\<C-E>", r"\<C-Y>", r"\<BS>", r"\<CR>"
    HELP = ["function! S(d) abort", "  return join(map(sort(keys(a:d)), 'v:val . \"=\" . string(a:d[v:val])'), ',')", "endfunction"]
    MAP = "inoremap <F2> <Cmd>let g:r = [pumvisible(), S(pum_getpos()), S(complete_info(['mode', 'pum_visible', 'selected'])), state('a'), mode(1), S(v:completed_item)]<CR>"
    def words(n, prefix="wo"):
        return " ".join(prefix + chr(97 + i // 26) + chr(97 + i % 26) for i in range(n))
    def lines(nwords, nlines, long=False):
        out = []
        for i in range(nlines):
            out.append(("filler line %d " % i) + (words(nwords) if i == 0 else ""))
        return out
    def q(l): return "'" + l.replace("'", "''") + "'"
    cases = []
    def show(keys):
        return "\n".join(HELP + [MAP])
    def case(opts, text, win, cursor, keys, extra=""):
        body = list(opts) + HELP + [MAP, "call setline(1, [%s])" % ", ".join(q(l) for l in text)] + win + [cursor]
        body += ['silent call feedkeys("A%s\\<F2>%s\\<Esc>", \'xt\')' % (keys, extra), "echo g:r"]
        cases.append("\n".join(body))
    nwords = [1, 2, 3, 12, 30]
    opts_list = [[], ["set pumheight=3"], ["set pumheight=5"], ["set pumwidth=30"], ["set number"], ["set signcolumn=yes"], ["set cot=menuone"], ["set cot=menu,noselect"], ["set cot=menu,noinsert"], ["set cot=menu,longest"], ["set cot=", ""], ["set number signcolumn=yes pumwidth=25"], ["set nowrap"], ["set cmdheight=3"], ["set laststatus=2"], ["set cot=menuone,noselect pumheight=4"]]
    wins = [[], ["vsplit"], ["split"], ["vsplit", "split"], ["split", "resize 10"], ["vsplit", "vertical resize 30"], ["tabnew", "tabprevious"] if False else []]
    seqs = [N, N+N, P, P+P, N+N+N+N+N, N+N+N+N+N+N+N+N+N+N+N+N, P+P+P+P+P+P+P, N+P+N, N+BS, "x"]
    for _ in range(700):
        nw = rnd.choice(nwords)
        nl = rnd.choice([3, 10, 20, 30, 60])
        text = lines(nw, nl)
        text.append("wo")
        row = rnd.choice([1, 2, nl // 2 + 1, nl, nl + 1]); row = min(row, len(text))
        opts = rnd.choice(opts_list)
        win = rnd.choice(wins)
        keys = "wo" if False else rnd.choice(seqs)
        cur = "call cursor(%d, 1)" % len(text)
        if rnd.random() < 0.5:
            cur = "normal! gg%dG" % row
        case(opts, text, win, cur, ("wo" if rnd.random() < 0.0 else "") + keys)
    return cases



def builtins():
    """The corpus `compl4`: `complete()`, `complete_add()`, `complete_check()`, `complete_info()`, `v:completed_item`, the events of the completion and `state()`/`mode()`."""
    import random as rmod
    rnd = rmod.Random(41)
    N, P, E, Y, BS, CR, SP = r"\<C-N>", r"\<C-P>", r"\<C-E>", r"\<C-Y>", r"\<BS>", r"\<CR>", " "
    HELP = [
     "function! S(d) abort",
     "  return join(map(sort(keys(a:d)), 'v:val . \"=\" . (type(a:d[v:val]) == v:t_dict ? \"{\" . S(a:d[v:val]) . \"}\" : string(a:d[v:val]))'), ',')",
     "endfunction",
     "function! Cf(startoff) abort",
     "  call complete(col('.') - a:startoff, g:items)",
     "  return ''",
     "endfunction",
    ]
    INFO = "let g:r = [pumvisible(), S(complete_info(['mode', 'pum_visible', 'selected'])), map(get(complete_info(['items']), 'items', []), 'S(v:val)'), S(v:completed_item), state('a'), mode(1)]"
    MAPS = ["inoremap <F2> <Cmd>%s<CR>" % INFO, "inoremap <F3> <C-R>=Cf(g:off)<CR>", "inoremap <F5> <Cmd>call Cf(g:off)<CR>", "inoremap <F4> <Cmd>let g:add = [complete_add('x'), complete_add({'word': 'y', 'kind': 'k'}), complete_add({}), complete_add(''), complete_add({'word': 'x'}), complete_add({'word': '', 'empty': 1})]<CR>", "inoremap <F6> <Cmd>let g:cc = complete_check()<CR>"]
    ITEMS = [
     "['aa', 'ab', 'ac']",
     "[{'word': 'aa', 'abbr': 'AA', 'kind': 'k', 'menu': 'm', 'info': 'i', 'user_data': {'x': 1}}, 'bb']",
     "['aa', 'aa', 'bb']",
     "[{'word': 'aa', 'dup': 1}, 'aa', 'ab']",
     "[{'word': ''}, {'word': '', 'empty': 1}, 'x']",
     "[{'abbr': 'no word'}, 'ok']",
     "[{'word': 'Ab', 'icase': 1}, 'Ac', 'ad']",
     "[1, 2, 3]",
     "[{'word': 'aa', 'equal': 1}, 'ab', 'xyz']",
     "map(range(30), '\"item\" . v:val')",
     "[]",
     "['one']",
     "[{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b']",
     "[{'word': 'aa', 'user_data': [1, 2]}, {'word': 'ab', 'user_data': 'str'}, {'word': 'ac', 'user_data': 5}]",
     "['xa', 'xb', 'ya', 'yb']",
    ]
    OPTS = ["", "set ic", "set cot=menuone", "set cot=menu,noinsert", "set cot=menu,noselect", "set cot=menu,longest", "set cot=", "set cot=menuone,noselect", "set cot=menu,noinsert,noselect", "set ic scs"]
    OFFS = [0, 1, 2, 3, -3, 10]
    AFTER = ["", N, P, N+N, P+P, "a", "x", BS, CR, E, Y, SP, N+Y, N+E, N+"x", N+N+N+N, "\\<F3>", "\\<F3>"+N]
    EVENTS = ["autocmd CompleteChanged * call add(g:ev, 'CC:' . S(v:event))",
              "autocmd CompleteDonePre * call add(g:ev, 'DP:' . S(complete_info(['mode', 'selected', 'pum_visible'])) . '|' . S(v:completed_item))",
              "autocmd CompleteDone * call add(g:ev, 'D:' . S(v:event) . '|' . S(v:completed_item))",
              "autocmd TextChangedP * call add(g:ev, 'TP')",
              "autocmd TextChangedI * call add(g:ev, 'TI')",
              ]
    cases = []
    def q(l): return "'" + l.replace("'", "''") + "'"
    def case(opt, items, off, prefix, keys, evs, text=("alpha", "al")):
        # An item with info opens a floating preview window with the default 'completeopt' (`popup`), which rim does not have.
        if "'info'" in items and "popup" not in opt and opt != "set cot=" and "cot" not in opt:
            opt = "set cot=menu,menuone"
        b = ([opt] if opt else []) + ["let g:ev = []"] + HELP + MAPS + evs
        b += ["call setline(1, [%s])" % ", ".join(q(l) for l in text), "normal! G", "let g:items = " + items, "let g:off = %d" % off]
        b += ['silent call feedkeys("A%s%s\\<F2>\\<Esc>", \'xt\')' % (prefix, keys), "echo g:r g:ev", "echo getline(1, '$') col('.')"]
        cases.append("\n".join(b))
    # complete() through <C-R>=
    NOMODE = EVENTS
    MODEEV = "autocmd ModeChanged * call add(g:ev, 'M:' . v:event.old_mode . '>' . v:event.new_mode . '|' . mode(1))"
    for _ in range(300):
        case(rnd.choice(OPTS), rnd.choice(ITEMS), rnd.choice(OFFS), "", "\\<F3>" + rnd.choice(AFTER), [] if rnd.random() < 0.6 else rnd.sample(NOMODE, rnd.randint(1, 4)))
    for _ in range(300):
        case(rnd.choice(OPTS), rnd.choice(ITEMS), rnd.choice(OFFS), "", "\\<F5>" + rnd.choice(AFTER), [] if rnd.random() < 0.5 else rnd.sample(NOMODE, rnd.randint(1, 4)))
    # keyword completion with events
    for _ in range(300):
        case(rnd.choice(OPTS), "[]", 0, "", rnd.choice(AFTER[1:]) + rnd.choice(AFTER), rnd.sample(EVENTS, rnd.randint(1, 5)), text=("alpha alpine alps alder", "al"))
    # ModeChanged: `ic` and back.
    for _ in range(150):
        kb = rnd.choice(AFTER[1:]) + rnd.choice(AFTER[1:8])
        b = ([rnd.choice(OPTS)] if rnd.random() < 0.7 else []) + ["let g:ev = []"] + HELP + [MODEEV] + ["call setline(1, ['alpha alpine alps alder', 'al'])", "normal! G", 'silent call feedkeys("A%s\\<Esc>", \'xt\')' % kb.replace("\\<F4>", "").replace("\\<F3>", ""), "echo g:ev getline(1, '$')"]
        cases.append("\n".join([x for x in b if x]))
    # complete_add and complete_check in Insert mode, with and without completion
    for _ in range(60):
        # (Neovim 0.12.7 crashes on a Backspace after `complete_add()` during a keyword completion.)
        case(rnd.choice(OPTS), rnd.choice(ITEMS), 0, "", rnd.choice([N, "\\<F5>"]) + "\\<F4>" + rnd.choice([x for x in AFTER if x not in (BS, "\\<F3>", "\\<F3>" + N)]), [])
        cases[-1] = cases[-1].replace("echo g:r g:ev", "echo g:r g:ev g:add")
    # complete_check(): a key that was typed interrupts, Ctrl+N and Ctrl+P that wait go on with the matches
    for _ in range(80):
        pre = rnd.choice(["", N, N+N, P, "a"])
        nxt = rnd.choice(["a", " ", "x", N, P, N+N, E, BS, "\\<Esc>a", "-"])
        b = ["let g:cc = -1"] + HELP + MAPS + ["call setline(1, ['alpha alpine alps alder', 'al'])", "normal! G", 'silent call feedkeys("A%s\\<F6>%s\\<F2>\\<Esc>", \'xt\')' % (pre, nxt), "echo g:cc g:r getline(1, '$') col('.')"]
        cases.append("\n".join(b))
    # errors and arguments
    misc = [
     "echo complete(1, ['a'])",
     "call complete(1, ['a'])",
     "echo S(complete_info())",
     "echo S(complete_info(['mode', 'pum_visible', 'selected', 'items', 'matches', 'completed', 'preinserted_text']))",
     "echo complete_info('mode')",
     "echo complete_info([])",
     "echo complete_info(['nothing'])",
     "echo pumvisible() pum_getpos()",
     "echo pumvisible(1)",
     "echo complete_check()",
     "echo complete_add('a')",
     "echo v:completed_item",
     "inoremap <F3> <C-R>=complete(col('.'), 5)<CR>\ncall feedkeys('A\\<F3>\\<Esc>', 'xt')\necho getline(1)",
     "inoremap <F3> <C-R>=complete('x', [])<CR>\ncall feedkeys('A\\<F3>\\<Esc>', 'xt')\necho getline(1)",
     "inoremap <F3> <C-R>=complete(-1, ['a'])<CR>\ncall feedkeys('A\\<F3>\\<Esc>', 'xt')\necho getline(1)",
     "inoremap <F3> <C-R>=complete(0, ['a'])<CR>\ncall feedkeys('A\\<F3>\\<Esc>', 'xt')\necho getline(1)",
     "inoremap <F3> <Cmd>call complete(1, [{'word': 'x'}, [1], 'y'])<CR>\ncall feedkeys('A\\<F3>\\<Esc>', 'xt')\necho getline(1) v:errmsg",
    ]
    for m in misc:
        cases.append("call setline(1, ['ab'])\nnormal! G$\n" + m)
    # ModeChanged around `<C-R>=`, `<Cmd>` and the `=` line: the expression runs in the mode it was typed in.
    CR_ = r"\<CR>"
    ES = r"\<Esc>"
    for pre in ("", N, N+N, "a"):
        for keys in (r"\<C-R>=string(mode(1))" + CR_, r"\<C-R>=1+1" + CR_, r"\<C-R>=1" + ES + ES, r"\<C-R>=" + ES,
                     r"\<F3>", r"\<F5>", r"\<F3>" + N, r"\<C-R>=Cf(0)" + CR_ + N):
            b = ["let g:ev = []"] + HELP + MAPS + [MODEEV, "call setline(1, ['alpha alpine alps alder', 'al'])", "normal! G", "let g:items = ['aa', 'ab']", "let g:off = 0",
                 'silent call feedkeys("A%s%s\\<Esc>", \'xt\')' % (pre, keys), "echo g:ev getline(1, '$') col('.')"]
            cases.append("\n".join(b))
    for keys in (r'"=5' + CR_ + "p", r'"=5' + ES, r'"=string(mode(1))' + CR_ + "p",
                 r'i\<C-O>"=5' + CR_ + "p" + ES):
        b = ["let g:ev = []", MODEEV, "call setline(1, ['alpha', 'al'])", "normal! G", 'silent call feedkeys("%s", \'xt\')' % keys, "echo g:ev getline(1, '$') col('.')"]
        cases.append("\n".join(b))
    return cases


def screen():
    """The corpus `compl5`: what the pop-up menu draws (text and which cells share a highlight) and the mode message, after each key."""
    import random as rmod
    rnd = rmod.Random(51)
    N, P, E, Y, BS = r"\<C-N>", r"\<C-P>", r"\<C-E>", r"\<C-Y>", r"\<BS>"
    HELP = [
     "function! Cf(startoff) abort",
     "  call complete(col('.') - a:startoff, g:items)",
     "  return ''",
     "endfunction",
     "function! Dump() abort",
     "  redraw",
     "  let seen = {}",
     "  let out = []",
     "  let Att = {c -> has_key(seen, c) ? seen[c] : extend(seen, {c: len(seen)})[c]}",
     "  let p = pum_getpos()",
     "  if !empty(p)",
     "    let c = float2nr(p.col)",
     "    let s0 = c > 0 ? c - 1 : 0",
     "    let rl = &rl",
     "    let bw = (&pumborder == '' || &pumborder == 'none') ? 0 : (&pumborder == 'shadow' ? 1 : 2)",
     "    let e0 = s0 + float2nr(p.width) + (c > 0) + ((p.scrollbar && bw != 2) ? 1 : 0) + bw - 1",
     "    if rl",
     "      let s0 = c - float2nr(p.width) + 1 - (p.scrollbar ? 1 : 0)",
     "      let e0 = c + (c < win_screenpos(0)[1] - 1 + winwidth(0) - 1 ? 1 : 0)",
     "    endif",
     "    for r in range(float2nr(p.row) + 1, min([24, float2nr(p.row) + float2nr(p.height) + bw]))",
     "      let t = '' | let a = ''",
     "      for k in range(s0 + 1, min([80, e0 + 1]))",
     "        let t .= screenstring(r, k)",
     "        let a .= Att(screenattr(r, k))",
     "      endfor",
     "      call add(out, t . '|' . a)",
     "    endfor",
     "  endif",
     "  call add(g:all, out)",
     "endfunction",
     "inoremap <F2> <Cmd>call Dump()<CR>",
     "inoremap <F3> <C-R>=Cf(g:off)<CR>",
     "inoremap <F5> <Cmd>call Cf(g:off)<CR>",
    ]
    ITEMS = [
     "['aa', 'ab', 'ac']",
     "[{'word': 'aa', 'abbr': 'AA', 'kind': 'k', 'menu': 'm'}, {'word': 'ab', 'kind': 'kind'}, {'word': 'ac', 'menu': 'extra text'}, 'ad']",
     "[{'word': 'long item text that is quite long indeed to see the width', 'menu': 'extra', 'kind': 'kind'}, 'b', {'word': 'c', 'kind': 'xx'}]",
     "map(range(30), '\"item\" . v:val')",
     "map(range(12), '{\"word\": \"w\" . v:val, \"kind\": \"k\" . repeat(\"x\", v:val % 4), \"menu\": repeat(\"m\", v:val % 5)}')",
     "[{'word': \"tab\\tword\", 'menu': \"a\\tb\"}, 'x']",
     "['日本語', 'ünï', {'word': 'wide', 'abbr': '日本語日本語', 'kind': '日'}, 'ascii']",
     "[{'word': 'Alpha', 'icase': 1}, 'ALPS', 'alder', 'alpine']",
     "['al', 'alp', 'alps', 'alpine', 'alpha']",
     "[{'word': 'one', 'menu': 'only menu'}]",
     "['xa', 'xb', 'ya', 'yb', 'xc']",
     "[{'word': 'a', 'abbr': 'abbr shown', 'kind': 'K', 'menu': 'M'}, {'word': 'b', 'abbr': 'b', 'kind': '', 'menu': 'M2'}, {'word': 'c', 'kind': 'only kind'}]",
    ]
    OPTS = ["", "set ic", "set pumheight=3", "set pumheight=6", "set pumwidth=30", "set pumwidth=1", "set nu", "set cot=menuone", "set cot=menu,noselect", "set cot=menu,longest",
            "set cot=menuone,noinsert", "set shm+=c", "set noshowmode", "set nowrap", "set ls=2"]
    KEYS = [N, P, N + N, P + P, N * 3, N * 5, P * 4, N * 8, "a", "x", "l", "p", BS, E, Y, N + "a", N + BS, N * 4 + P * 2, "al", N + "\\<C-L>", r"\<Down>", r"\<Up>", r"\<PageDown>", r"\<PageUp>", r"\<Down>" * 4, r"\<Up>" * 3, r"\<PageDown>" * 2, N + r"\<PageDown>", r"\<PageDown>\<PageUp>"]
    cases = []
    def q(l): return "'" + l.replace("'", "''") + "'"
    def case(opt, lines, cursor, items, pre, keylist):
        b = ["set nonu noru nosc"] + ([opt] if opt else []) + ["let g:all = []"] + HELP
        b += ["call setline(1, [%s])" % ", ".join(q(l) for l in lines), cursor, "let g:items = " + items, "let g:off = %d" % rnd.choice([0, 0, 0, 1, 2])]
        seq = pre + "".join(k + r"\<F2>" for k in keylist)
        b += ['silent call feedkeys("A%s\\<Esc>", \'xt\')' % seq, "echo g:all getline(1, '$') col('.')"]
        cases.append("\n".join(b))
    WORDS = ["alpha", "alpine", "alps", "alder", "Alpha", "ALPS", "algae", "almond", "alert", "alibi", "align", "alloy", "allow", "ally", "altar", "alter", "always", "alt", "al_x", "alphabetical_long_word_here"]
    # complete() items under many options, cursor places and keys
    for _ in range(330):
        pad = rnd.choice([0, 0, 5, 20, 40, 60, 70, 74, 78])
        top = rnd.choice([0, 0, 3, 10, 18, 21])
        lines = [""] * top + [" " * pad + rnd.choice(["al", "x", "", "a"])]
        cur = "normal! G"
        sel = rnd.choice(["\\<F3>", "\\<F5>"])
        case(rnd.choice(OPTS), lines, cur, rnd.choice(ITEMS), sel + r"\<F2>", [rnd.choice(KEYS) for _ in range(rnd.randint(1, 4))])
    # keyword completion
    for _ in range(330):
        n = rnd.randint(3, 22)
        words = rnd.sample(WORDS, min(n, len(WORDS)))
        top = rnd.choice([0, 0, 2, 8, 15, 20])
        pad = rnd.choice([0, 0, 10, 40, 66, 74])
        lines = [" ".join(words[i:i + 4]) for i in range(0, len(words), 4)]
        lines = lines + [""] * max(0, top - len(lines)) + [" " * pad + rnd.choice(["al", "a", "A", "AL", "alp"])]
        case(rnd.choice(OPTS), lines, "normal! G", "[]", "", [N] + [rnd.choice(KEYS) for _ in range(rnd.randint(1, 4))])
    # the options of the menu: 'completeitemalign', 'pumborder', 'pummaxwidth', and the groups of an item
    HLI = ["[{'word': 'aa', 'abbr': 'AA', 'abbr_hlgroup': 'PumA', 'kind': 'k', 'kind_hlgroup': 'PumK', 'menu': 'm'}, {'word': 'ab', 'abbr_hlgroup': 'PumA'}, {'word': 'ac', 'kind': 'kk', 'kind_hlgroup': 'PumK', 'menu': 'extra'}, {'word': 'al', 'abbr_hlgroup': 'NoSuchGroup'}]",
           "map(range(14), '{\"word\": \"al\" . v:val, \"abbr_hlgroup\": v:val % 3 == 0 ? \"PumA\" : \"\", \"kind\": \"k\", \"kind_hlgroup\": \"PumK\"}')"]
    BORDERS = ["", "single", "double", "rounded", "solid", "bold", "shadow", "none", "+,-,+,|,+,-,+,|", "a,b,c,d,e,f,g,h"]
    CIA = ["abbr,kind,menu", "kind,abbr,menu", "menu,kind,abbr", "abbr,menu,kind", "kind,menu,abbr", "menu,abbr,kind"]
    MOPTS = ["set cia=%s" % c for c in CIA] + ["set pumborder=%s" % b for b in BORDERS if b] + ["set pmw=%d" % n for n in (3, 8, 12, 20)] + ["set pmw=12 pw=5", "set pmw=0"]
    def mcase(opts, lines, items, keylist, extra=()):
        b = ["set nonu noru nosc"] + list(opts) + ["hi PumA ctermfg=1 ctermbg=3 cterm=bold guifg=#ff0000", "hi PumK ctermfg=4 cterm=underline guibg=#00ff00", "let g:all = []"] + HELP
        b += ["call setline(1, [%s])" % ", ".join(q(l) for l in lines), "normal! G", "let g:items = " + items, "let g:off = %d" % rnd.choice([0, 0, 1, 2])]
        b += ['silent call feedkeys("A\\<F3>\\<F2>%s\\<Esc>", \'xt\')' % "".join(k + r"\<F2>" for k in keylist), "echo g:all getline(1, '$') col('.')"]
        cases.append("\n".join(b))
    for _ in range(260):
        pad = rnd.choice([0, 0, 5, 20, 40, 60, 70, 74, 78])
        top = rnd.choice([0, 0, 3, 10, 18, 21])
        lines = [""] * top + [" " * pad + rnd.choice(["al", "x", "", "a"])]
        opts = rnd.sample(MOPTS, rnd.randint(1, 3)) + ([rnd.choice(["set pumheight=4", "set pumwidth=25", "set pumwidth=1", "set nu"])] if rnd.random() < 0.3 else [])
        mcase(opts, lines, rnd.choice(ITEMS + HLI + HLI), [rnd.choice(KEYS) for _ in range(rnd.randint(1, 3))])
    # 'pumblend', with and without RGB colors, with the borders (a blank cell of the menu shows the text under it)
    for _ in range(140):
        pad = rnd.choice([5, 20, 40, 60, 70, 74])
        top = rnd.choice([0, 0, 3, 10])
        opts = ["set pumblend=%d" % rnd.choice([5, 10, 30, 50, 80, 100])] + ([rnd.choice(["set tgc", "set tgc", "set notgc"])] if rnd.random() < 0.6 else []) + ([rnd.choice(["set pumborder=single", "set pumborder=shadow", "set pumborder=solid", "set pmw=10"])] if rnd.random() < 0.5 else [])
        # (A cell of a shadow lets the text under it through: that char is not reproduced, so there is none under a shadow.)
        lines = ([] if any("shadow" in o for o in opts) else ["alpha beta gamma delta " * 3] * 2) + [""] * top + [" " * pad + rnd.choice(["al", "x", "a"])]
        # (A menu that reaches the last rows of the screen is over the status line: what Neovim blends there is not reproduced.)
        mcase(opts, lines, rnd.choice([i for i in ITEMS + HLI if "range(30)" not in i]), [rnd.choice(KEYS) for _ in range(rnd.randint(1, 3))])
    # the menu of a 'rightleft' window: from the cell of the word to the left, the scroll bar on its left
    for _ in range(200):
        pad = rnd.choice([0, 0, 5, 20, 40, 60, 70, 74, 78])
        top = rnd.choice([0, 0, 3, 10, 18, 21])
        lines = [""] * top + [" " * pad + rnd.choice(["al", "x", "", "a"])]
        opts = ["set rl"] + rnd.sample(["set pumheight=4", "set pumwidth=25", "set pumwidth=1", "set nu", "set cot=menuone,noinsert", "set pmw=10", "set cia=kind,abbr,menu", "set nowrap"], rnd.randint(0, 2))
        mcase(opts, lines, rnd.choice(ITEMS + HLI), [rnd.choice(KEYS) for _ in range(rnd.randint(1, 3))])
    # a menu that blends over text (wide chars too), the cursor line, the `~` rows and the status line
    for _ in range(220):
        pad = rnd.choice([5, 20, 40, 60, 70, 74])
        top = rnd.choice([0, 0, 3, 10, 14, 18, 21])
        opts = ["set pumblend=%d" % rnd.choice([5, 30, 50, 80, 100]), rnd.choice(["set tgc", "set notgc"])] + rnd.sample(["set cursorline", "set laststatus=2", "set pumborder=shadow", "set pumborder=single", "set pmw=10", "set nu"], rnd.randint(0, 3))
        text = rnd.choice(["alpha beta gamma delta " * 3, "日本語 wide 日本語 text 日本語 more " * 3, "a日b日c日d日e日f日g日h " * 4])
        lines = [text] * rnd.choice([0, 1, 2, 3]) + [""] * top + [" " * pad + rnd.choice(["al", "x", "a"])]
        # (A menu of many rows reaches the status line or the `~` rows past the text, which are not blended as Neovim does: no long lists.)
        mcase(opts, lines, rnd.choice([i for i in ITEMS + HLI if "range(" not in i]), [rnd.choice(KEYS) for _ in range(rnd.randint(1, 3))])
    # a long menu that reaches the rows past the text and a status line, blended
    for _ in range(120):
        opts = ["set pumblend=%d" % rnd.choice([10, 30, 50, 100]), rnd.choice(["set tgc", "set notgc"]), rnd.choice(["set laststatus=1", "set laststatus=0", "set laststatus=2", "set laststatus=2", "set laststatus=2 | split"])] + rnd.sample(["set cursorline", "set pumborder=single", "set nu"], rnd.randint(0, 2))
        lines = [rnd.choice(["alpha beta gamma delta " * 3, ""])] * rnd.choice([0, 1, 3]) + [""] * rnd.choice([10, 15, 18]) + [" " * rnd.choice([5, 30]) + "a"]
        mcase(opts, lines, rnd.choice([i for i in ITEMS + HLI if "range(" in i]), [rnd.choice(KEYS) for _ in range(rnd.randint(1, 3))])
    return cases


def ctrlx():
    """The corpus `compl6`: the modes of Ctrl+X (whole lines, file names, command lines, registers, scrolling, Ctrl+Z, the local
    keyword completion, "Adding" a word or a line after the one completed) and what `mode()` and `complete_info()` say
    after each key (the mode message itself is in the unit tests: a headless Neovim does not draw it)."""
    import random as rmod
    rnd = rmod.Random(61)
    X, N, P, E, Y, L, BS, CR = r"\<C-X>", r"\<C-N>", r"\<C-P>", r"\<C-E>", r"\<C-Y>", r"\<C-L>", r"\<BS>", r"\<CR>"
    F, V, R, Z = r"\<C-F>", r"\<C-V>", r"\<C-R>", r"\<C-Z>"
    HELP = [
     "function! S(d) abort",
     "  return join(map(sort(keys(a:d)), 'v:val . \"=\" . string(a:d[v:val])'), ',')",
     "endfunction",
     # (The mode message is not drawn by a redraw of a headless Neovim: the unit tests of rim check it.)
     "function! Dump() abort",
     "  call add(g:all, [mode(1), S(complete_info(['mode', 'selected'])), pumvisible(), line('w0')])",
     "endfunction",
     "inoremap <F2> <Cmd>call Dump()<CR>",
     # (The registers `*` and `+` read the clipboard: an empty one.)
     "let g:clipboard = {'name': 'none', 'copy': {'+': {l, t -> 0}, '*': {l, t -> 0}}, 'paste': {'+': {-> []}, '*': {-> []}}}",
    ]
    TEXTS = {
     "lines": ["alpha beta", "  alpine line here", "alpha gamma", "\tal tab line", "other", "al"],
     "words": ["foo bar baz", "foo qux", "foobar end", "fo"],
     "join": ["start alpha", "beta gamma", "delta", "start"],
     "sol": ["alpha", "beta gamma", "alpha delta", "al"],
     "case": ["Alpha Beta", "ALPINE", "al"],
     "empty": ["", "x"],
     "para": ["one two", "", "one three", "one"],
     "paren": ["call foo", ")bar baz", "call"],
    }
    OPTS = ["", "", "set ic", "set ic inf", "set cot=menuone", "set cot=longest", "set cot=menu,noinsert", "set cot=menu,noselect", "set noshowmode", "set shm+=c", "set cpt=", "set ic scs"]
    AFTER = ["", "", "x", " ", BS, E, Y, CR, N, P, L]
    SEQS = [
     X + L, X + L + L, X + L + N, X + L + P, X + L + L + L, X + L + Y, X + L + E, X + L + X + L, X + L + X + L + X + L, X + L + BS,
     X + N, X + P, X + N + N, X + N + X + N, N + X + N, N + X + X + N, X + N + X + P, P + X + P + X + P, N + X + N + X + N, X + P + X + P,
     N + X + P, P + X + N, X + N + X + N + X + N, X + X + N, X + X + P, X + X + X + N,
     X + Z, X + "a", X, X + X, X + N + Z, X + L + Z, X + E, X + Y, X + "\\<Esc>",
     X + L + X + N, X + N + X + L, X + R, X + R + N, X + R + X + R, X + "\\<C-]>",
    ]
    # (Ctrl+X Ctrl+F of an empty name lists the current directory, which has other files in Neovim; after the error of Ctrl+X Ctrl+]
    # a headless Neovim writes the mode message where a redirection gets it; with an empty 'complete' Ctrl+X Ctrl+L is typed as a char
    # and a Ctrl+E after it deletes the lines above the cursor (a `compl_lnum` left from no completion: not copied).)
    def fine(opt, keys):
        return not ("\\<C-]>" in keys and keys.index("\\<C-]>") < len(keys) - 7) and not (opt == "set cpt=" and X + L in keys)
    cases = []
    def q(l): return "'" + l.replace("'", "''") + "'"
    def case(opt, text, keys, pre=(), cursor="normal! G$", cmd="A", dump=True):
        b = ["set nonu noru nosc"] + ([opt] if opt else []) + ["let g:all = []"] + HELP + list(pre)
        b += ["call setline(1, [%s])" % ", ".join(q(l) for l in text), cursor]
        seq = "".join(k + (r"\<F2>" if dump else "") for k in keys)
        # With 'noshowmode' what is said after the mode name is a message: in what the redirection gets.
        b += ['%s feedkeys("%s%s\\<Esc>", \'xt\')' % ("call" if "noshowmode" in opt else "silent call", cmd, seq), "echo g:all getline(1, '$') line('.') col('.')"]
        b += ["call append(line('$'), 'ZZ')", "normal! G$.", "echo getline(1, '$') line('.') col('.')"]
        cases.append("\n".join(b))
    def split(seq):
        out, i = [], 0
        while i < len(seq):
            if seq.startswith("\\<", i):
                j = seq.index(">", i) + 1
            else:
                j = i + 1
            out.append(seq[i:j]); i = j
        return out
    # every sequence over every text
    for t in TEXTS:
        for sq in SEQS:
            case("", TEXTS[t], split(sq))
    # random options and keys after the sequence
    for _ in range(900):
        t = rnd.choice(list(TEXTS)); sq = rnd.choice(SEQS) + rnd.choice(AFTER) + rnd.choice(AFTER); opt = rnd.choice(OPTS)
        if fine(opt, sq):
            case(opt, TEXTS[t], split(sq))
    # whole lines from the middle of a line, the indent, an empty line
    for _ in range(120):
        t = rnd.choice(["lines", "para", "case"]); sq = rnd.choice([X + L, X + L + L, X + L + X + L, X + L + N + N, X + L + P + P])
        case(rnd.choice(OPTS), TEXTS[t], split(sq), cursor=rnd.choice(["normal! 2G0", "normal! 2G$", "normal! 4G0", "normal! G0", "normal! 2G3|"]), cmd=rnd.choice(["i", "a", "A", "o", "O"]))
    # the other buffers of 'complete' for Ctrl+X Ctrl+L and Ctrl+N after Ctrl+X Ctrl+N
    for _ in range(150):
        pre = ["set hidden", "call setline(1, ['alpha from other', 'alpine other line'])", "hide enew"]
        sq = rnd.choice([X + L, X + L + L + L, X + N + N + N, N + N + N, X + L + X + L, X + P + P])
        case(rnd.choice(OPTS + ["set cpt=.,b", "set cpt=b", "set cpt=w,b"]), TEXTS[rnd.choice(["lines", "words", "sol"])], split(sq), pre=pre)
    # file names (no uppercase: the file system of macOS ignores case, and 'fileignorecase' is on there)
    FILES = ["call mkdir('sub/alpine', 'p')", "call writefile([], 'sub/alpha.txt')", "call writefile([], 'sub/alps.c')", "call writefile([], 'sub/beta')", "call writefile([], 'sub/alpine/deep')"]
    for _ in range(200):
        pfx = rnd.choice(["sub/al", "sub/", "sub/alp", "sub/alpine/", "sub/b", "sub/x", "x sub/al", "(sub/al", "sub/alpine/d", "sub/alpine/", "sub/al", "x"])
        sq = rnd.choice([X + F, X + F + F, X + F + N, X + F + P, X + F + F + F, X + F + "i", X + F + BS, X + F + E, X + F + Y, X + F + X + F, X + F + "/"])
        case(rnd.choice(OPTS + ["set wic", "set wig=*.c"]), ["first", pfx], split(sq) + split(rnd.choice(AFTER)), pre=FILES)
    # command lines
    for _ in range(200):
        # (Only command lines whose lists of rim are those of Neovim: the commands, functions, options and filetypes rim has are not all of
        # them.)
        line = rnd.choice(["set nonu", "set nu", "let g:x = str", "e sub/al", "au BufR", "hi Comm", "  sil e sub/al", "xyz", "au BufRead * set nu"])
        sq = rnd.choice([X + V, X + V + V, X + V + N, X + V + P, X + V + X + V, X + V + X + N, X + V + X + L, X + V + Z, X + V + X + Z, X + V + "x", X + V + "\\<C-Q>"])
        case(rnd.choice(OPTS), ["first", line], split(sq) + split(rnd.choice(AFTER)), pre=FILES)
    # registers
    REGS = ["call setreg('a', 'alphabet soup al')", "call setreg('b', ['alpine line', 'altogether here'], 'l')", "call setreg('-', 'aloud')", "call setreg('1', ['alpha', 'albeit'], 'l')", "call setreg('c', 'Alps ALTO', 'b')", "call setreg('0', 'xal alx')"]
    for _ in range(200):
        sq = rnd.choice([X + R, X + R + R, X + R + N, X + R + P, X + R + X + R, X + R + X + R + X + R, X + R + "a", X + R + E, X + R + "=1+1\\<CR>", X + R + "\\<C-Y>"])
        case(rnd.choice(OPTS), ["first", rnd.choice(["al", "", "x al", "Al", "alp"])], split(sq) + split(rnd.choice(AFTER)), pre=rnd.sample(REGS, rnd.randint(0, len(REGS))))
    # scrolling
    for _ in range(150):
        n = rnd.choice([1, 2, 5, 12, 30])
        sq = X + "".join(rnd.choice([E, Y]) for _ in range(n))
        text = ["line %d" % i for i in range(1, rnd.choice([5, 40, 100]))]
        case(rnd.choice(["", "set so=3", "set so=0", "set wrap", "set nowrap", "set so=10"]), text, split(sq) + split(rnd.choice(["", "x", E, Y, N, X + E])), cursor=rnd.choice(["normal! 20Gzt", "normal! 20Gzz", "normal! 20Gzb", "normal! Gzb", "normal! gg"]))
    # mappings of the keys of a Ctrl+X mode are not used then
    for _ in range(60):
        maps = rnd.sample(["inoremap <C-L> LL", "inoremap <C-N> NN", "inoremap <C-E> EE", "inoremap <C-F> FF", "inoremap <C-P> PP", "inoremap <C-R> RR"], rnd.randint(1, 3))
        sq = rnd.choice(SEQS) + rnd.choice(AFTER); opt = rnd.choice(OPTS)
        if fine(opt, sq):
            case(opt, TEXTS[rnd.choice(list(TEXTS))], split(sq), pre=maps)
    # the messages of completion functions and options rim does not have
    for sq in [X + "\\<C-U>", X + "\\<C-O>", X + "\\<C-U>" + N, X + "\\<C-O>x"]:
        case("", TEXTS["words"], split(sq))
    # events and the mode name in them
    EV = ["autocmd CompleteDone * call add(g:all, 'D:' . S(v:event))", "autocmd CompleteDonePre * call add(g:all, 'DP:' . S(complete_info(['mode'])))", "autocmd ModeChanged * call add(g:all, 'M:' . v:event.old_mode . '>' . v:event.new_mode)"]
    for _ in range(150):
        sq = rnd.choice(SEQS) + rnd.choice(AFTER); opt = rnd.choice(OPTS)
        if fine(opt, sq):
            case(opt, TEXTS[rnd.choice(list(TEXTS))], split(sq), pre=rnd.sample(EV, rnd.randint(1, 3)), dump=rnd.random() < 0.5)
    return cases


def funcs():
    """The corpus `compl7`: 'completefunc' and 'omnifunc' (Ctrl+X Ctrl+U, Ctrl+X Ctrl+O): the values of the options (names, `function()`,
    `funcref()`, lambdas, wrong ones), `:set`, `:setlocal`, `:setglobal` and new buffers, what the function is called with and what it
    returns (a column, -1, -2, -3, a List, a Dictionary with `words` and `refresh`, items with `abbr`, `menu`, `kind`, errors), and the
    keys after it."""
    import random as rmod
    rnd = rmod.Random(71)
    X, N, P, E, Y, L, BS, CR = r"\<C-X>", r"\<C-N>", r"\<C-P>", r"\<C-E>", r"\<C-Y>", r"\<C-L>", r"\<BS>", r"\<CR>"
    U, O = r"\<C-U>", r"\<C-O>"
    HELP = [
     "function! S(d) abort",
     "  return join(map(sort(keys(a:d)), 'v:val . \"=\" . string(a:d[v:val])'), ',')",
     "endfunction",
     "function! Dump() abort",
     "  call add(g:all, [mode(1), S(complete_info(['mode', 'selected'])), pumvisible(), getline('.'), col('.')])",
     "endfunction",
     "inoremap <F2> <Cmd>call Dump()<CR>",
     "function! Start() abort",
     "  let line = getline('.')",
     "  let start = col('.') - 1",
     "  while start > 0 && line[start - 1] =~ '[a-zA-Z]'",
     "    let start -= 1",
     "  endwhile",
     "  return start",
     "endfunction",
     "let g:words = ['alpha', 'alpine', 'beta', 'Alps', 'al', 'alphabet']",
     "function! Words(base) abort",
     "  return filter(copy(g:words), 'v:val =~ \"^\" . a:base')",
     "endfunction",
    ]
    # findstart, then the matches: the body of a function F(findstart, base)
    BODIES = {
     "list": ["if a:findstart", "  call add(g:log, 'fs')", "  return Start()", "endif", "call add(g:log, 'b:' . a:base)", "return Words(a:base)"],
     "dict": ["if a:findstart", "  return Start()", "endif", "call add(g:log, 'b:' . a:base)", "return {'words': Words(a:base)}"],
     "always": ["if a:findstart", "  return Start()", "endif", "call add(g:log, 'b:' . a:base)", "return {'words': Words(a:base), 'refresh': 'always'}"],
     "items": ["if a:findstart", "  return Start()", "endif", "return map(Words(a:base), '{\"word\": v:val, \"abbr\": toupper(v:val), \"menu\": \"m\", \"kind\": \"k\"}')"],
     "cancel": ["if a:findstart", "  call add(g:log, 'fs')", "  return -2", "endif", "call add(g:log, 'never')", "return ['x']"],
     "leave": ["if a:findstart", "  return -3", "endif", "return ['x']"],
     "cursor": ["if a:findstart", "  return -1", "endif", "call add(g:log, 'b:' . a:base)", "return ['one', 'two']"],
     "far": ["if a:findstart", "  return 100", "endif", "call add(g:log, 'b:' . a:base)", "return ['one', 'two']"],
     "zero": ["if a:findstart", "  return 0", "endif", "call add(g:log, 'b:' . a:base)", "return [a:base . 'x', a:base . 'y']"],
     "str": ["if a:findstart", "  return '2'", "endif", "call add(g:log, 'b:' . a:base)", "return ['s1', 's2']"],
     "none": ["if a:findstart", "  return Start()", "endif", "return []"],
     "num": ["if a:findstart", "  return Start()", "endif", "return 5"],
     "error": ["if a:findstart", "  return Start()", "endif", "return nosuchvar"],
     "throw": ["if a:findstart", "  throw 'oops'", "endif", "return []"],
     "edit": ["if a:findstart", "  return Start()", "endif", "call setline(1, 'changed')", "return ['zz']"],
     "add": ["if a:findstart", "  return Start()", "endif", "call complete_add('added')", "call add(g:log, complete_check())", "return Words(a:base)"],
     "move": ["if a:findstart", "  call cursor(1, 1)", "  return Start()", "endif", "return Words(a:base)"],
     "dups": ["if a:findstart", "  return Start()", "endif", "return ['al', 'al', {'word': 'al', 'dup': 1}, '', {'word': '', 'empty': 1}, 'alto']"],
    }
    TEXTS = [["first line", "al"], ["first", "x al"], ["first", ""], ["alpha beta", "  Al"], ["first", "alp"], ["first", "be"]]
    OPTS = ["", "", "set cot=menuone", "set cot=longest", "set cot=menu,noinsert", "set cot=menu,noselect", "set noshowmode", "set ic", "set shm+=c"]
    # (Ctrl+U and Ctrl+O after a completion are the keys of Insert mode, not of these modes: not here.)
    AFTER = ["", "", "", N, P, N + N, P + P, BS, BS + BS, "p", "x", Y, E, CR, " ", L, N + Y]
    # (After an error a headless Neovim writes the mode message of the next completion where a redirection gets it: the bodies that
    # give one are not followed by more keys.)
    ERRS = ("error", "throw", "edit", "num", "str")
    cases = []
    def q(l): return "'" + l.replace("'", "''") + "'"
    def split(seq):
        out, i = [], 0
        while i < len(seq):
            j = seq.index(">", i) + 1 if seq.startswith("\\<", i) else i + 1
            out.append(seq[i:j]); i = j
        return out
    def case(opt, body, setopt, keys, text, pre=(), cmd="A"):
        b = ["set nonu noru nosc"] + ([opt] if opt else []) + ["let g:all = []", "let g:log = []"] + HELP
        b += ["function! F(findstart, base) abort"] + ["  " + l for l in BODIES[body]] + ["endfunction"] + list(pre)
        b += ["call setline(1, [%s])" % ", ".join(q(l) for l in text), "normal! G$"] + setopt
        seq = "".join(k + r"\<F2>" for k in split(keys))
        b += ['%s feedkeys("%s%s\\<Esc>", \'xt\')' % ("call" if "noshowmode" in opt else "silent call", cmd, seq), "echo g:all g:log getline(1, '$') col('.')"]
        b += ["call append(line('$'), 'ZZ')", "normal! G$.", "echo getline(1, '$')"]
        cases.append("\n".join(b))
    # (Both options are set: after the error of an empty one a headless Neovim writes the mode message of the next completion where a
    # redirection gets it. The values of the options have their own cases below.)
    SETS = [["set cfu=F ofu=F"], ["setlocal cfu=F ofu=F"], ["set cfu=function('F') ofu=funcref('F')"], ["set cfu={a,\\ b\\ ->\\ F(a,\\ b)} ofu=F"], ["let &cfu = 'F'", "let &l:ofu = 'F'"], ["let &ofu = 'F'", "setlocal cfu=F"]]
    # every body with the keys of each function
    for body in BODIES:
        for keys in [X + U, X + O, X + U + N, X + U + P, X + U + "a", X + U + BS, X + U + X + U, X + O + O, X + U + E, X + U + Y]:
            if body in ERRS and keys in (X + U + N, X + U + P, X + U + X + U, X + O + O):
                continue
            setopt = ["set cfu=F ofu=F"]
            case("", body, setopt, keys, rnd.choice(TEXTS))
    for _ in range(700):
        body = rnd.choice(list(BODIES))
        setopt = rnd.choice(SETS)
        keys = rnd.choice([X + U, X + O, X + U + X + U, N + X + U, X + U + X + O, X + O + X + U]) + rnd.choice(AFTER) + rnd.choice(AFTER)
        if body in ERRS:
            keys = rnd.choice([X + U, X + O]) + rnd.choice(["", "x", BS, Y, E])
        case(rnd.choice(OPTS), body, setopt, keys, rnd.choice(TEXTS), cmd=rnd.choice(["A", "A", "i", "o"]))
    # the values of the options: shown, wrong ones, the local and the global value in a new buffer
    VALS = ["F", "function('F')", "funcref('F')", "{a,\\ b\\ ->\\ F(a,\\ b)}", "1abc", "{x", "function('NoSuch')", "NoSuch", "", "s:F", "<SNR>1_F", "{->\\ 1}", "funcref('F',\\ [1])"]
    for _ in range(300):
        v = rnd.choice(VALS); w = rnd.choice(VALS)
        cmds = [rnd.choice(["set", "setlocal", "setglobal"]) + " cfu=" + v, rnd.choice(["set", "setlocal", "setglobal"]) + " ofu=" + w,
                "echo &cfu &l:cfu &g:cfu &ofu &l:ofu &g:ofu", rnd.choice(["new", "enew", "split", ""]), "echo &cfu &l:cfu &g:cfu &ofu"]
        cases.append("\n".join(["set nonu noru nosc", "let g:log = []", "function! F(findstart, base) abort"] + ["  " + l for l in BODIES["list"]] + ["endfunction",
                     "call setline(1, ['al'])"] + [c for c in cmds if c] + ["normal! G$", 'silent! call feedkeys("A\\<C-X>\\<C-U>\\<Esc>", \'xt\')', "echo getline(1, '$') g:log v:errmsg", "set cfu? ofu?"]))
    # the events and complete_info() in a completion function
    EV = ["autocmd CompleteDone * call add(g:log, 'D:' . S(v:event))", "autocmd CompleteDonePre * call add(g:log, 'DP:' . S(complete_info(['mode'])))", "autocmd CompleteChanged * call add(g:log, 'CC:' . get(v:event.completed_item, 'word', '-'))"]
    for _ in range(150):
        case(rnd.choice(OPTS), rnd.choice(["list", "dict", "always", "items", "add"]), rnd.choice(SETS), rnd.choice([X + U, X + O]) + rnd.choice(AFTER) + rnd.choice(AFTER), rnd.choice(TEXTS), pre=rnd.sample(EV, rnd.randint(1, 3)))
    return cases


def cptfunc():
    """The corpus `compl8`: the items `F`, `F{func}` and `o` of 'complete' with Ctrl+N and Ctrl+P: functions that start at the word, before
    it or nowhere (-2, -3), that say `refresh: 'always'`, that fail; with the other items (`.`, `w`), their `^N`, and the keys after."""
    import random as rmod
    rnd = rmod.Random(81)
    X, N, P, E, Y, L, BS, CR = r"\<C-X>", r"\<C-N>", r"\<C-P>", r"\<C-E>", r"\<C-Y>", r"\<C-L>", r"\<BS>", r"\<CR>"
    HELP = [
     "function! S(d) abort",
     "  return join(map(sort(keys(a:d)), 'v:val . \"=\" . string(a:d[v:val])'), ',')",
     "endfunction",
     "function! Dump() abort",
     "  let i = complete_info(['mode', 'selected', 'items'])",
     "  call add(g:all, [mode(1), i.mode, i.selected, map(copy(i.items), 'v:val.word'), pumvisible(), getline('.'), col('.')])",
     "endfunction",
     "inoremap <F2> <Cmd>call Dump()<CR>",
     "function! Start() abort",
     "  let line = getline('.')",
     "  let start = col('.') - 1",
     "  while start > 0 && line[start - 1] =~ '[a-zA-Z]'",
     "    let start -= 1",
     "  endwhile",
     "  return start",
     "endfunction",
     "function! Words(base, words) abort",
     "  return filter(copy(a:words), 'v:val =~ \"^\" . a:base')",
     "endfunction",
     "function! G(findstart, base) abort",
     "  if a:findstart",
     "    call add(g:log, 'G1')",
     "    return Start()",
     "  endif",
     "  call add(g:log, 'G:' . a:base . ':' . getline('.'))",
     "  return Words(a:base, ['alfa', 'algol', 'gopher', 'alpha'])",
     "endfunction",
     "function! H(findstart, base) abort",
     "  if a:findstart",
     "    return Start()",
     "  endif",
     "  call add(g:log, 'H:' . a:base)",
     "  return {'words': Words(a:base, ['alhambra', 'alto', 'ham']), 'refresh': 'always'}",
     "endfunction",
     "function! B(findstart, base) abort",
     "  if a:findstart",
     "    return 0",
     "  endif",
     "  call add(g:log, 'B:' . a:base)",
     "  return [a:base . 'X', 'xx ' . a:base]",
     "endfunction",
     "function! C(findstart, base) abort",
     "  if a:findstart",
     "    return g:fs",
     "  endif",
     "  call add(g:log, 'C:' . a:base)",
     "  return ['cee']",
     "endfunction",
     "function! O(findstart, base) abort",
     "  if a:findstart",
     "    return Start()",
     "  endif",
     "  call add(g:log, 'O:' . a:base)",
     "  return [{'word': 'alomni', 'menu': 'o'}, 'omega']",
     "endfunction",
    ]
    CPTS = [".,F", "F,.", "F", "o", "F,o", ".,FG", "FG", "FG,.", "FG^2,.", ".^1,FG", "FH", "FH,.", ".,FH", "FB", "FB,.", "FC", ".,FC,FG", "w,FG", ".^2,FG^1", "FG,FH", "o,FG", ".,o,F"]
    TEXTS = [["alpha beta algebra", "al"], ["alpha beta", "x al"], ["alpha", ""], ["alpha all", "  al"], ["gamma", "xy go"]]
    OPTS = ["", "", "set cot=menuone", "set cot=longest", "set cot=menu,noinsert", "set cot=menu,noselect", "set ic", "set noshowmode"]
    KEYS = [N, P, N + N, P + P, N + N + N, N + "a", N + BS, N + Y, N + E, N + N + Y, BS + N, "p" + N, N + "p", N + "h", P + "a", N + BS + BS, N + L, X + N, N + CR]
    cases = []
    def q(l): return "'" + l.replace("'", "''") + "'"
    def split(seq):
        out, i = [], 0
        while i < len(seq):
            j = seq.index(">", i) + 1 if seq.startswith("\\<", i) else i + 1
            out.append(seq[i:j]); i = j
        return out
    def case(opt, cpt, text, keys, sets, fs=None):
        b = ["set nonu noru nosc"] + ([opt] if opt else []) + ["let g:all = []", "let g:log = []"] + HELP
        if fs is not None:
            b.append("let g:fs = %d" % fs)
        b += sets + ["set cpt=" + cpt.replace(",", "\\,") if False else "set cpt=" + cpt]
        b += ["call setline(1, [%s])" % ", ".join(q(l) for l in text), "normal! G$"]
        seq = "".join(k + r"\<F2>" for k in split(keys))
        b += ['%s feedkeys("A%s\\<Esc>", \'xt\')' % ("call" if "noshowmode" in opt else "silent call", seq), "echo g:all g:log getline(1, '$') col('.')"]
        b += ["call append(line('$'), 'ZZ')", "normal! G$.", "echo getline(1, '$')"]
        cases.append("\n".join(b))
    SETS = [["set cfu=G ofu=O"], ["set cfu=H ofu=O"], ["set cfu=B ofu=G"], ["set cfu= ofu="], ["set cfu=G"], ["setlocal cfu=G ofu=O"]]
    for cpt in CPTS:
        for keys in [N, P, N + N, N + "a", N + BS]:
            case("", cpt, rnd.choice(TEXTS), keys, ["set cfu=G ofu=O"], fs=rnd.choice([-3, -2, -1, 0, 1, 2, 50]))
    for _ in range(900):
        case(rnd.choice(OPTS), rnd.choice(CPTS), rnd.choice(TEXTS), rnd.choice(KEYS), rnd.choice(SETS), fs=rnd.choice([-3, -2, -1, 0, 1, 2, 50]))
    return cases


def dict_cases():
    """The corpus `compl9`: 'dictionary', 'thesaurus' and 'thesaurusfunc': Ctrl+X Ctrl+K, Ctrl+X Ctrl+T, the items `k`, `k{file}`, `s`,
    `s{file}` of 'complete', files with wildcards, missing files, several words of a thesaurus line, the case options, the empty options
    (their errors), and the values of the options with `:set`, `:setlocal`, `:setglobal`."""
    import random as rmod
    rnd = rmod.Random(91)
    X, N, P, E, Y, L, BS, CR = r"\<C-X>", r"\<C-N>", r"\<C-P>", r"\<C-E>", r"\<C-Y>", r"\<C-L>", r"\<BS>", r"\<CR>"
    K, T = r"\<C-K>", r"\<C-T>"
    HELP = [
     "function! Dump() abort",
     "  let i = complete_info(['mode', 'selected', 'items'])",
     "  call add(g:all, [mode(1), i.mode, i.selected, map(copy(i.items), 'v:val.word . \"/\" . v:val.menu'), pumvisible(), getline('.'), col('.')])",
     "endfunction",
     "inoremap <F2> <Cmd>call Dump()<CR>",
     "function! TF(findstart, base) abort",
     "  if a:findstart",
     "    let line = getline('.')",
     "    let start = col('.') - 1",
     "    while start > 0 && line[start - 1] =~ '[a-zA-Z]'",
     "      let start -= 1",
     "    endwhile",
     "    return start",
     "  endif",
     "  call add(g:log, 'TF:' . a:base)",
     "  return [{'word': a:base . 'syn', 'menu': 'tf'}, 'other']",
     "endfunction",
     "call mkdir('dd', 'p')",
     "call writefile(['alpha', 'alphabet', 'Alpine', 'beta', 'altogether always', 'gamma alpaca', 'ALTO'], 'dd/words.txt')",
     "call writefile(['alpine', 'albatross', 'zeta'], 'dd/more.dic')",
     "call writefile(['alto', 'alpha'], 'dd/dup.dic')",
     "call writefile(['angry mad furious', 'alpha first beginning', 'big large huge', 'all every entire whole', 'alert awake, watchful'], 'dd/thes.txt')",
     "call writefile(['also too likewise', 'alpha omega'], 'dd/thes2.txt')",
    ]
    # (The options take no wildcards (`E474`): the items `k{file}` of 'complete' have them.)
    DICTS = ["dd/words.txt", "dd/more.dic", "dd/words.txt,dd/more.dic", "dd/dup.dic,dd/more.dic", "dd/nosuch.txt,dd/more.dic", "dd/more.dic,dd/words.txt", "dd/*.dic"]
    THES = ["dd/thes.txt", "dd/thes2.txt", "dd/thes.txt,dd/thes2.txt", "dd/thes2.txt,dd/thes.txt", "dd/nosuch"]
    TEXTS = [["first", "al"], ["first", "x al"], ["first", "Al"], ["first", "ALP"], ["first", "be"], ["first", ""], ["alpha in buffer", "alp"], ["first", "an"], ["first", "big"]]
    OPTS = ["", "", "set cot=menuone", "set cot=longest", "set cot=menu,noinsert", "set cot=menu,noselect", "set ic", "set ic inf", "set ic scs", "set noshowmode"]
    AFTER = ["", "", N, P, N + N, P + P, BS, "p", "x", Y, E, CR, L, N + Y]
    cases = []
    def q(l): return "'" + l.replace("'", "''") + "'"
    def split(seq):
        out, i = [], 0
        while i < len(seq):
            j = seq.index(">", i) + 1 if seq.startswith("\\<", i) else i + 1
            out.append(seq[i:j]); i = j
        return out
    # (After the error of an empty option a headless Neovim writes the mode message of the next completion where a redirection gets it:
    # such a case is left out.)
    def risky(sets, keys):
        has = lambda o: any((" %s=" % o) in x and not x.endswith("=") and "*" not in x for x in sets)
        return (K in keys and not has("dict")) or (T in keys and not (has("tsr") or has("tsrfu")))
    def case(opt, sets, text, keys, cmd="A"):
        if risky(sets, keys) and len(split(keys)) > 2:
            return
        b = ["set nonu noru nosc"] + ([opt] if opt else []) + ["let g:all = []", "let g:log = []"] + HELP + sets
        b += ["call setline(1, [%s])" % ", ".join(q(l) for l in text), "normal! G$"]
        seq = "".join(k + r"\<F2>" for k in split(keys))
        b += ['%s feedkeys("%s%s\\<Esc>", \'xt\')' % ("call" if "noshowmode" in opt else "silent call", cmd, seq), "echo g:all g:log getline(1, '$') col('.')"]
        b += ["call append(line('$'), 'ZZ')", "normal! G$.", "echo getline(1, '$')"]
        cases.append("\n".join(b))
    # Ctrl+X Ctrl+K and Ctrl+X Ctrl+T over each value
    for d in DICTS:
        for keys in [X + K, X + K + N, X + K + P, X + K + K, X + K + "p", X + K + BS]:
            case("", ["set dict=" + d], rnd.choice(TEXTS), keys)
    for t in THES:
        for keys in [X + T, X + T + N, X + T + P, X + T + N + N + N, X + T + T]:
            case("", ["set tsr=" + t], rnd.choice(TEXTS), keys)
    for _ in range(500):
        sets = []
        if rnd.random() < 0.8:
            sets.append(rnd.choice(["set", "setlocal", "setglobal"]) + " dict=" + rnd.choice(DICTS))
        if rnd.random() < 0.7:
            sets.append(rnd.choice(["set", "setlocal", "setglobal"]) + " tsr=" + rnd.choice(THES))
        if rnd.random() < 0.25:
            sets.append(rnd.choice(["set", "setlocal", "setglobal"]) + " tsrfu=TF")
        keys = rnd.choice([X + K, X + T, X + K + N, X + T + N, X + K + X + K, X + T + X + T, X + K + X + T]) + rnd.choice(AFTER)
        case(rnd.choice(OPTS), sets, rnd.choice(TEXTS), keys, cmd=rnd.choice(["A", "A", "o", "i"]))
    # the items k and s of 'complete'
    CPTS = [".,k", "k", "k,.", "kdd/more.dic", "kdd/*.dic,.", ".,kdd/nosuch", "s", ".,s", "sdd/thes2.txt", "k,s", ".,k^2", "s^1,.", "kdd/words.txt^3"]
    for _ in range(500):
        sets = ["set cpt=" + rnd.choice(CPTS)]
        if rnd.random() < 0.8:
            sets.append("set dict=" + rnd.choice(DICTS))
        if rnd.random() < 0.7:
            sets.append("set tsr=" + rnd.choice(THES))
        if rnd.random() < 0.2:
            sets.append("set tsrfu=TF")
        case(rnd.choice(OPTS), sets, rnd.choice(TEXTS), rnd.choice([N, P, N + N, P + P, N + N + N]) + rnd.choice(AFTER))
    # the values of the options, the errors of empty ones, Ctrl+K and Ctrl+T outside the mode
    for _ in range(150):
        sets = [rnd.choice(["set", "setlocal", "setglobal"]) + " " + rnd.choice(["dict=dd/words.txt", "dict=", "tsr=dd/thes.txt", "tsr=", "tsrfu=TF", "tsrfu=", "tsrfu={a,\\ b\\ ->\\ TF(a,\\ b)}", "tsrfu=1x", "dict+=dd/more.dic", "dict^=dd/more.dic", "dict-=dd/words.txt"]) for _ in range(rnd.randint(1, 3))]
        sets += ["echo &dict &l:dict &g:dict &tsr &l:tsr &g:tsr &tsrfu &l:tsrfu &g:tsrfu", rnd.choice(["new", "enew", ""]), "echo &dict &l:dict &tsr &tsrfu"]
        case(rnd.choice(OPTS), [x for x in sets if x], rnd.choice(TEXTS), rnd.choice([X + K, X + T]))
    return cases


def cotopts():
    """The corpus `compl10`: the values `fuzzy`, `nosort`, `nearest` and `preinsert` of 'completeopt' with Ctrl+N, Ctrl+P, the modes of
    Ctrl+X (lines, files, dictionaries) and `complete()`: the order of the items, the one selected, the text and the cursor after each
    key, `preinserted()` and the `preinserted_text` of `complete_info()`."""
    import random as rmod
    rnd = rmod.Random(101)
    X, N, P, E, Y, L, BS, CR = r"\<C-X>", r"\<C-N>", r"\<C-P>", r"\<C-E>", r"\<C-Y>", r"\<C-L>", r"\<BS>", r"\<CR>"
    HELP = [
     "function! Dump() abort",
     "  let i = complete_info(['mode', 'selected', 'items', 'preinserted_text'])",
     "  call add(g:all, [mode(1), i.selected, map(copy(i.items), 'v:val.word'), i.preinserted_text, preinserted(), pumvisible(), getline('.'), col('.')])",
     "endfunction",
     "inoremap <F2> <Cmd>call Dump()<CR>",
     "inoremap <F3> <C-R>=Cf()<CR>",
     "function! Cf() abort",
     "  call complete(col('.') - 2, ['foobar', 'fooxbar', 'barfoo', 'fob', 'xfoxob'])",
     "  return ''",
     "endfunction",
     "call mkdir('fz/sub', 'p')",
     "call writefile([], 'fz/foobar.txt')",
     "call writefile([], 'fz/fbar.c')",
     "call writefile([], 'fz/xyzfoo')",
     "call writefile([], 'fz/sub/foo')",
     "call writefile(['foobar fbx', 'xfooy', 'fabulous of'], 'fz/words')",
    ]
    TEXTS = {
     "kw": ["foobar fizzbuzz fuzzy", "far food fbr", "", "xfoo foxtrot", "fb"],
     "near": ["alpha", "alps", "", "alto", "al", "", "alpine", "alder"],
     "case": ["FooBar fooBAR Fizz", "fb"],
     "line": ["  foo bar baz", "fiddle bar", "  fob", "fb"],
     "jp": ["日本語 日本酒 にほん", "日酒"],
     "far": ["alpha", "", "", "", "", "", "", "", "", "almond", "x", "al", "x", "altogether"],
    }
    COTS = ["fuzzy", "fuzzy,menuone", "fuzzy,noinsert", "fuzzy,noselect", "fuzzy,nosort", "fuzzy,longest", "fuzzy,menuone,noinsert", "fuzzy,menuone,nosort,noselect",
            "nearest", "nearest,menuone", "nearest,noselect", "nearest,longest", "nearest,fuzzy",
            "preinsert", "preinsert,menuone", "preinsert,menuone,noselect", "preinsert,menuone,noinsert", "preinsert,menuone,longest", "preinsert,fuzzy,menuone", "menuone,preinsert,nearest"]
    OPTS = ["", "", "set ic", "set ic scs", "set ic inf", "set noshowmode"]
    AFTER = ["", "", N, P, N + N, P + P, BS, "o", "x", Y, E, CR, " ", L, N + Y, "\\<C-J>", "\\<Tab>"]
    cases = []
    def q(l): return "'" + l.replace("'", "''") + "'"
    def split(seq):
        out, i = [], 0
        while i < len(seq):
            j = seq.index(">", i) + 1 if seq.startswith("\\<", i) else i + 1
            out.append(seq[i:j]); i = j
        return out
    def case(opt, cot, text, keys, cursor="normal! G$", cmd="A", pre=()):
        b = ["set nonu noru nosc"] + ([opt] if opt else []) + ["set cot=" + cot, "let g:all = []"] + HELP + list(pre)
        b += ["call setline(1, [%s])" % ", ".join(q(l) for l in text), cursor]
        seq = "".join(k + r"\<F2>" for k in split(keys))
        b += ['%s feedkeys("%s%s\\<Esc>", \'xt\')' % ("call" if "noshowmode" in opt else "silent call", cmd, seq), "echo g:all getline(1, '$') line('.') col('.')"]
        b += ["call append(line('$'), 'ZZ')", "normal! G$.", "echo getline(1, '$')"]
        cases.append("\n".join(b))
    for cot in COTS:
        for t in ["kw", "near", "case", "line"]:
            for keys in [N, P, N + N, P + P, N + "o", N + BS]:
                case("", cot, TEXTS[t], keys)
    for _ in range(700):
        t = rnd.choice(list(TEXTS))
        cur = "normal! G$" if t != "far" else rnd.choice(["normal! G$", "normal! 12G$", "normal! 11G$"])
        keys = rnd.choice([N, P, N + N, P + P, N + N + N, "o" + N, N + "o", N + "ox", N + BS + BS]) + rnd.choice(AFTER) + rnd.choice(AFTER)
        case(rnd.choice(OPTS), rnd.choice(COTS), TEXTS[t], keys, cursor=cur, cmd=rnd.choice(["A", "A", "a"]))
    # the modes of Ctrl+X: whole lines, file names, a dictionary, complete()
    for _ in range(400):
        mode = rnd.choice(["line", "file", "dict", "eval"])
        cot = rnd.choice(COTS)
        if mode == "line":
            text, keys = TEXTS["line"], X + L + rnd.choice(["", L, N, P, L + L])
        elif mode == "file":
            text, keys = ["first", rnd.choice(["fz/fb", "fz/fo", "fz/", "fz/sub/f", "fz/xz", "fz/foobar"])], X + "\\<C-F>" + rnd.choice(["", N, P, "\\<C-F>"])
        elif mode == "dict":
            text, keys = ["first", rnd.choice(["fb", "fo", "fbs", "xy"])], X + "\\<C-K>" + rnd.choice(["", N, P, "\\<C-K>"])
        else:
            text, keys = ["first", rnd.choice(["fob", "fo", "xx fb"])], "\\<F3>" + rnd.choice(["", N, P, N + N])
        pre = ["set dict=fz/words"] if mode == "dict" else []
        case(rnd.choice(OPTS), cot, text, keys + rnd.choice(AFTER), pre=pre)
    return cases


def scan_cases():
    """The corpus `compl11`: the messages `Scanning: {buffer}` and `Scanning dictionary: {file}` with `C` out of 'shortmess' (other
    windows, hidden and unloaded buffers, 'dictionary', 'thesaurus', the items `k` and `s` of 'complete', a name cut to the row, `t` out of
    'shortmess', `c` in it, 'noshowmode'), the event `Progress` they give, and none with `C` (the default)."""
    import random as rmod
    rnd = rmod.Random(111)
    X, N, P, K, T = r"\<C-X>", r"\<C-N>", r"\<C-P>", r"\<C-K>", r"\<C-T>"
    long = "dd/" + "x" * 90 + ".txt"
    HELP = [
     "let g:p = []",
     "autocmd Progress * call add(g:p, [expand('<amatch>'), mode()])",
     "call mkdir('dd', 'p')",
     "call writefile(['alpha', 'alphabet', 'Alpine'], 'dd/words.txt')",
     "call writefile(['alpine', 'albatross'], 'dd/more.dic')",
     "call writefile(['alto', 'alder'], 'dd/f1.txt')",
     "call writefile(['alms'], 'dd/f2.txt')",
     "call writefile(['alpha first beginning', 'also too'], 'dd/thes.txt')",
     "call writefile(['alloy'], '%s')" % long,
    ]
    SHM = ["set shm-=C", "set shm-=C", "set shm-=Ct", "set shm-=C shm+=c", "set shm-=C nosmd", ""]
    SETUP = [
     ["call setline(1, ['alpha alps'])", "new"],
     ["call setline(1, ['alpha alps'])", "new", "split"],
     ["badd dd/f1.txt", "badd dd/f2.txt"],
     ["set hidden", "edit dd/f1.txt", "enew"],
     ["badd dd/f1.txt", "call setline(1, ['albert'])", "new"],
     ["set dict=dd/words.txt,dd/more.dic"],
     ["set dict=dd/*.dic,dd/nosuch"],
     ["set dict=%s" % long],
     ["set tsr=dd/thes.txt"],
     ["set dict=dd/words.txt", "badd dd/f2.txt"],
    ]
    CPT = ["", "", "set cpt=.,w", "set cpt=b,u", "set cpt=k,.", "set cpt=.,s,k", "set cpt=kdd/more.dic", "set cpt=u"]
    KEYS = [N, P, N + N, X + K, X + T, X + K + N, X + N, X + P, N + P]
    cases = []
    for _ in range(140):
        setup, keys = rnd.choice(SETUP), rnd.choice(KEYS)
        # (After the error of an empty option a headless Neovim writes the mode message of the next completion where a redirection gets
        # it: such a case is left out.)
        if keys.count("\\<") > 2 and ((K in keys and not any("dict=" in x for x in setup)) or (T in keys and not any("tsr=" in x for x in setup))):
            continue
        b = ["set nonu noru nosc"] + HELP + [x for x in [rnd.choice(SHM), rnd.choice(CPT)] if x] + setup
        b += ["call setline(1, ['first', 'al'])", "normal! G$"]
        b += ['silent call feedkeys("A%s\\<Esc>", \'xt\')' % keys, "echo g:p getline(1, '$') col('.')"]
        cases.append("\n".join(b))
    return cases


def preview_cases():
    """The corpus `compl12`: `preview` in 'completeopt': the preview window of the info of a match (made above the window, 3 rows or
    'previewheight', taller for more lines, a "wipeout" buffer, the window entered again, the events), the menu that does not go over
    it, Ctrl+N, Ctrl+P, Ctrl+E, Ctrl+Y and undo after it; 'previewwindow' (`E590`), 'previewheight', `:pedit`, `:pbuffer`, `:pclose`,
    `Ctrl+W P`, `Ctrl+W z`, `win_gettype()`, `%w` and `%W`."""
    import random as rmod
    rnd = rmod.Random(121)
    X, U, N, P, E, Y = r"\<C-X>", r"\<C-U>", r"\<C-N>", r"\<C-P>", r"\<C-E>", r"\<C-Y>"
    HELP = [
     "function! Dump() abort",
     "  let w = map(range(1, winnr('$')), {_, v -> [winheight(v), getwinvar(v, '&pvw'), bufname(winbufnr(v)), win_gettype(v)]})",
     "  let pv = filter(range(1, winnr('$')), {_, v -> getwinvar(v, '&pvw')})",
     "  let t = empty(pv) ? [] : [getbufline(winbufnr(pv[0]), 1, '$'), getbufvar(winbufnr(pv[0]), '&bt'), getbufvar(winbufnr(pv[0]), '&bh'), getbufvar(winbufnr(pv[0]), '&bl'), getbufvar(winbufnr(pv[0]), '&ma'), getbufvar(winbufnr(pv[0]), '&mod'), getwinvar(pv[0], '&wfh')]",
     "  call add(g:all, [mode(1), complete_info(['selected']).selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size', 'scrollbar'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), w, t, getline('.'), col('.')])",
     "endfunction",
     "inoremap <F2> <Cmd>call Dump()<CR>",
     "function! CF(findstart, base) abort",
     "  if a:findstart",
     "    let line = getline('.')",
     "    let start = col('.') - 1",
     "    while start > 0 && line[start - 1] =~ '[a-z]'",
     "      let start -= 1",
     "    endwhile",
     "    return start",
     "  endif",
     "  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})",
     "endfunction",
     "set cfu=CF",
     "let g:all = []",
     "let g:ev = []",
     "for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']",
     "  exe 'autocmd ' . e . ' * call add(g:ev, \"' . e . ':\" . expand(\"<abuf>\"))'",
     "endfor",
     "call writefile(['pv one', 'pv two'], 'Xpvfile')",
    ]
    INFOS = ["'one line'", "\"two\\nlines\"", "\"a\\nb\\nc\\nd\\ne\"", "\"x\\n\"", "''", "\"1\\n2\\n3\\n4\\n5\\n6\\n7\\n8\\n9\\n10\\n11\\n12\\n13\\n14\"", "\"\\tTab\\nend\""]
    def items():
        out = []
        for w in rnd.sample(["alpha", "alps", "alpine", "altar", "also", "alto"], rnd.randint(1, 5)):
            d = "{'word': '%s'" % w
            if rnd.random() < 0.8:
                d += ", 'info': %s" % rnd.choice(INFOS)
            out.append(d + "}")
        return "let g:items = [" + ", ".join(out) + "]"
    COT = ["menu,preview", "menuone,preview", "menuone,preview", "preview", "menu,preview,noselect", "menuone,longest,preview", "menuone,noinsert,preview", "menuone"]
    PVH = ["", "", "set pvh=1", "set pvh=2", "set pvh=5", "set pvh=0", "set pvh=20"]
    LAYOUT = [[], [], ["split"], ["split", "wincmd j"], ["set splitbelow"], ["pedit Xpvfile"], ["new", "set pvw", "wincmd p"], ["set lines=10"], ["vsplit"], ["5split"]]
    AFTER = ["", "", N, P, N + N, P + P, E, Y, N + Y, "x", r"\<BS>", r"\<CR>"]
    POST = [[], [], ["pclose"], ["wincmd P", "echo winnr() &pvw win_gettype()", "wincmd p"], ["wincmd z"], ["normal! u", "echo getline(1, '$')"],
            ["echo nvim_eval_statusline('%w%W', {'winid': win_getid(1)}).str nvim_eval_statusline('%w%W', {'winid': win_getid(2)}).str"],
            ["set pvw", "echo &pvw"], ["pclose!", "echo winnr('$')"], ["pedit Xpvfile", "echo winnr('$') winnr()"], ["pbuffer 1", "echo winnr('$')"]]
    cases = []
    for _ in range(320):
        b = ["set nonu noru nosc"] + HELP + ["set cot=" + rnd.choice(COT)] + [x for x in [rnd.choice(PVH)] if x] + [items()]
        b += rnd.choice(LAYOUT)
        b += ["call setline(1, ['first', 'al'])", "normal! G$"]
        keys = X + U + rnd.choice(AFTER) + rnd.choice(AFTER)
        def split(seq):
            out, i = [], 0
            while i < len(seq):
                j = seq.index(">", i) + 1 if seq.startswith("\\<", i) else i + 1
                out.append(seq[i:j]); i = j
            return out
        seq = "".join(k + r"\<F2>" for k in split(keys))
        b += ['silent call feedkeys("A%s\\<Esc>", \'xt\')' % seq, "echo g:all", "echo g:ev", "echo winnr('$') winnr() getline(1, '$')"]
        b += rnd.choice(POST)
        cases.append("\n".join(b))
    # 'previewwindow' and 'previewheight' alone, and the commands
    for c in [["set pvw", "split", "set pvw", "echo &pvw", "wincmd p", "echo &pvw &g:pvw"], ["set pvw", "split", "let &pvw = 1", "echo &pvw"], ["split", "set pvw", "wincmd p", "setlocal pvw", "echo &pvw"],
              ["set pvw", "split", "setglobal pvw", "echo &g:pvw &pvw"], ["set pvh=-3", "echo &pvh", "set pvh=0", "echo &pvh"], ["wincmd P"], ["pclose", "echo winnr('$')"],
              ["pedit Xpvfile", "echo winnr('$') winnr() winheight(1) winheight(2) getwinvar(1, '&pvw')", "wincmd P", "echo winnr() bufname()", "pclose", "echo winnr('$')"],
              ["set pvh=4", "pedit Xpvfile", "echo winheight(1)"], ["set pvh=0", "pedit Xpvfile", "echo winheight(1) winheight(2)"], ["pedit +2 Xpvfile", "echo winnr() line('.')", "wincmd P", "echo line('.')"],
              ["pedit Xpvfile", "pedit", "echo winnr('$') winnr()"], ["badd Xpvfile", "pbuffer Xpvfile", "echo winnr('$') bufname(winbufnr(1))"], ["pedit Xpvfile", "split", "pclose", "echo winnr('$') winnr()"],
              ["pedit Xpvfile", "wincmd P", "close", "echo winnr('$') winnr() &pvw"], ["pedit Xpvfile", "wincmd P", "split", "echo winnr('$') winnr() &pvw"], ["pedit Xpvfile", "wincmd P", "enew", "echo &pvw"],
              ["pedit Xpvfile", "1wincmd w", "only", "echo winnr('$')"], ["vertical pedit Xpvfile", "echo winwidth(1) winheight(1)"], ["set splitbelow", "pedit Xpvfile", "echo getwinvar(2, '&pvw')"],
              ["split", "pedit Xpvfile", "wincmd j", "wincmd j", "close", "echo winnr() getwinvar(winnr(), '&pvw')"],
              ["pedit Xpvfile", "set cot=menuone,preview cfu=CF", "let g:items = [{'word': 'alpha', 'info': 'x'}]", "call setline(1, ['al'])", 'silent call feedkeys("A\\<C-X>\\<C-U>\\<Esc>", \'xt\')',
               "echo bufloaded(2) bufnr('$') &hidden", "echo 'x'", "pedit Xpvfile", "echo bufloaded(2) winnr('$')"],
              ["set nohidden", "pedit Xpvfile", "set cot=menuone,preview cfu=CF", "let g:items = [{'word': 'alpha', 'info': 'x'}]", "call setline(1, ['al'])", 'silent call feedkeys("A\\<C-X>\\<C-U>\\<Esc>", \'xt\')',
               "echo bufloaded(2) bufnr('$')", "echo 'x'", "pedit Xpvfile", "echo bufloaded(2) winnr('$')"],
              ["edit Xpvfile", "enew", "echo 'x'", "edit Xpvfile", "echo 'y'"]]:
        cases.append("\n".join(["set nonu noru nosc", "let g:ev = []", "call writefile(['pv one', 'pv two'], 'Xpvfile')"] + HELP[7:18] + c))
    return cases


def popup_cases():
    """The corpus `compl13`: `popup` in 'completeopt': the info of a match in a float next to the menu (`win_float_create_preview`,
    `pum_adjust_info_position`): after each key the float (`complete_info()` `preview_winid`, its config, buffer and options), the windows
    and the menu; hidden for a match without info or none selected, closed with the menu; with `preview` too, a split, a narrow screen."""
    import random as rmod
    rnd = rmod.Random(131)
    X, U, N, P, E, Y = r"\<C-X>", r"\<C-U>", r"\<C-N>", r"\<C-P>", r"\<C-E>", r"\<C-Y>"
    HELP = [
     "function! Dump() abort",
     "  let ci = complete_info(['selected'])",
     "  let pw = get(ci, 'preview_winid', 0)",
     "  let f = pw == 0 ? [] : [sort(items(filter(nvim_win_get_config(pw), {k -> index(['row', 'col', 'width', 'height', 'hide', 'relative', 'anchor', 'focusable', 'style', 'border', 'zindex'], k) >= 0}))), getbufline(winbufnr(pw), 1, '$'), map(['&bt', '&bh', '&bl', '&ma', '&mod'], {_, o -> getbufvar(winbufnr(pw), o)}), map(['&wrap', '&so', '&nu', '&list', '&winhl', '&scl', '&fdc'], {_, o -> getwinvar(pw, o)}), bufname(winbufnr(pw)), get(ci, 'preview_bufnr', -1) == winbufnr(pw)]",
     "  call add(g:all, [mode(1), ci.selected, pumvisible(), map(['row', 'col', 'height', 'width', 'size'], {_, k -> get(pum_getpos(), k, -1)}), winnr(), winnr('$'), win_getid(), map(range(1, winnr('$')), {_, v -> [win_getid(v), win_gettype(v), winheight(v)]}), f, getline('.'), col('.')])",
     "endfunction",
     "inoremap <F2> <Cmd>call Dump()<CR>",
     "function! Set(i, o) abort",
     "  try",
     "    let r = nvim__complete_set(a:i, a:o)",
     "  catch",
     "    call add(g:all, ['set', v:exception])",
     "    return",
     "  endtry",
     "  let w = get(r, 'winid', 0)",
     "  call add(g:all, ['set', sort(keys(r)), w == win_getid(), w == 0 ? [] : [getbufline(get(r, 'bufnr', 0), 1, '$'), getwinvar(w, '&wfb'), map(['row', 'col', 'width', 'height', 'hide'], {_, k -> nvim_win_get_config(w)[k]}), get(complete_info(['selected']), 'preview_winid', 0) == w]])",
     "endfunction",
     "inoremap <F3> <Cmd>call Set(g:set_i, g:set_o)<CR>",
     "function! CF(findstart, base) abort",
     "  if a:findstart",
     "    let line = getline('.')",
     "    let start = col('.') - 1",
     "    while start > 0 && line[start - 1] =~ '[a-z]'",
     "      let start -= 1",
     "    endwhile",
     "    return start",
     "  endif",
     "  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})",
     "endfunction",
     "set cfu=CF",
     "let g:all = []",
     "let g:ev = []",
     "for e in ['WinNew', 'WinEnter', 'WinLeave', 'BufNew', 'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'BufWipeout', 'WinClosed']",
     "  exe 'autocmd ' . e . ' * call add(g:ev, \"' . e . ':\" . expand(\"<abuf>\"))'",
     "endfor",
    ]
    INFOS = ["'one line'", "\"two\\nlines\"", "\"a\\nb\\nc\\nd\\ne\"", "\"x\\n\"", "''", "\"1\\n2\\n3\\n4\\n5\\n6\\n7\\n8\\n9\\n10\\n11\\n12\\n13\\n14\"",
             "\"\\tTab\\nend\"", "'a very long line of information that goes on and on past the width of most screens and windows here'", "'日本語の情報'"]
    def items():
        out = []
        for w in rnd.sample(["alpha", "alps", "alpine", "altar", "also", "alto"], rnd.randint(1, 5)):
            d = "{'word': '%s'" % w
            if rnd.random() < 0.8:
                d += ", 'info': %s" % rnd.choice(INFOS)
            out.append(d + "}")
        return "let g:items = [" + ", ".join(out) + "]"
    COT = ["menu,popup", "menuone,popup", "menuone,popup", "popup", "menu,popup,noselect", "menuone,longest,popup", "menuone,noinsert,popup", "menuone,popup,preview"]
    LAYOUT = [[], [], [], ["split"], ["vsplit"], ["set columns=40"], ["set lines=10"], ["set pumwidth=40"], ["set nowrap"]]
    LINE = ["'al'", "'al'", "repeat(' ', 50) . 'al'", "repeat(' ', 70) . 'al'"]
    AFTER = ["", "", N, P, N + N, P + P, E, Y, N + Y, "x", r"\<BS>", r"\<CR>"]
    POST = [[], [], ["echo winnr('$')"], ["echo map(range(1, winnr('$')), {_, v -> win_gettype(v)})"], ["normal! u", "echo getline(1, '$')"]]
    cases = []
    for _ in range(300):
        b = ["set nonu noru nosc"] + HELP + ["set cot=" + rnd.choice(COT)] + [items()]
        b += rnd.choice(LAYOUT)
        b += ["call setline(1, ['first', %s])" % rnd.choice(LINE), "normal! G$"]
        keys = X + U + rnd.choice(AFTER) + rnd.choice(AFTER)
        def split(seq):
            out, i = [], 0
            while i < len(seq):
                j = seq.index(">", i) + 1 if seq.startswith("\\<", i) else i + 1
                out.append(seq[i:j]); i = j
            return out
        seq = "".join(k + r"\<F2>" for k in split(keys))
        b += ['silent call feedkeys("A%s\\<Esc>", \'xt\')' % seq, "echo g:all", "echo g:ev", "echo winnr('$') winnr() getline(1, '$')"]
        b += rnd.choice(POST)
        cases.append("\n".join(b))
    # `nvim__complete_set()`: the info of the selected item set from a mapping (`pum_set_info`).
    SETS = ["{'info': 'set info'}", "{'info': \"two\\nset lines\"}", "{'info': ''}", "{}", "{'info': 3}", "{'nope': 1}", "[]"]
    for _ in range(80):
        b = ["set nonu noru nosc"] + HELP + ["set cot=" + rnd.choice(COT + ["menuone", "menu,preview"])] + [items()]
        b += rnd.choice(LAYOUT)
        b += ["call setline(1, ['first', %s])" % rnd.choice(LINE), "normal! G$"]
        b += ["let g:set_i = %s" % rnd.choice(["0", "0", "1", "-1", "2", "'x'"]), "let g:set_o = %s" % rnd.choice(SETS)]
        keys = [X, U] + rnd.sample([r"\<F3>", N, P, r"\<F3>", ""], 3) + [r"\<F3>"]
        seq = "".join(k + r"\<F2>" for k in keys)
        b += ['silent call feedkeys("A%s\\<Esc>", \'xt\')' % seq, "echo g:all", "echo g:ev", "echo winnr('$') winnr() getline(1, '$')"]
        b += rnd.choice(POST)
        cases.append("\n".join(b))
    # Outside of completion.
    cases.append("\n".join(["set cot=menu,popup", "echo nvim__complete_set(0, {'info': 'x'})", "set cot=menu", "try | call nvim__complete_set(0, {'info': 'x'}) | catch | echo v:exception | endtry"]))
    return cases


for mode, fn in (("popup", popup_cases), ("multi", multi), ("pum", pum), ("builtins", builtins), ("screen", screen), ("ctrlx", ctrlx), ("funcs", funcs), ("cptfunc", cptfunc), ("dict", dict_cases), ("cotopts", cotopts), ("scan", scan_cases), ("preview", preview_cases)):
    if len(sys.argv) > 1 and sys.argv[1] == mode:
        sys.stdout.write('\n"---\n'.join(fn()) + "\n")
        sys.exit(0)
sys.stdout.write('\n"---\n'.join(cases) + "\n")
