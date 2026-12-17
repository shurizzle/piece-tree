#!/usr/bin/env python3
"""Writes the corpus `diff`: diff mode (`diff.c`): `:diffthis`, `:diffoff`, `:diffsplit`, `:diffupdate`, `:diffget`/`:diffput`,
`do`/`dp`, `]c`/`[c`, 'diff', 'diffopt', the edits that move the diff blocks (`diff_mark_adjust`), linematch, the inline changes
(`diff_hlID()`), the filler lines (`diff_filler()`), the top line and filler of the windows, the folds of 'foldmethod' `diff`, the
options diff mode sets and gives back. Fixed cases, then random ones.

Usage: python3 -I tools/diff_cases.py [seed] [count] > crates/rim/src/editor/script/cases/diff.vim (seed 1, 300 random cases),
then record it with `tools/vimscript_oracle.py`.
"""
import random
import sys

# What a case ends with: for each window its buffer, 'diff', the options diff mode changes, the filler lines above each line (and
# below the last), the highlight of each column of each line (`diff_hlID()`: `.` none, `A` DiffAdd, `C` DiffChange, `T` DiffText,
# `X` DiffTextAdd), the folds, the cursor, the top line and its filler lines; then the current window and 'scrollopt'.
STATE = r'''function! DiffState() abort
  let names = {'DiffAdd': 'A', 'DiffChange': 'C', 'DiffText': 'T', 'DiffTextAdd': 'X', 'DiffDelete': 'D'}
  let r = []
  for w in range(1, winnr('$'))
    let id = win_getid(w)
    let n = line('$', id)
    let fill = win_execute(id, 'for l in range(1, ' . (n + 1) . ') | echon diff_filler(l) . " " | endfor')
    let hl = []
    for l in range(1, n)
      let s = ''
      for c in range(1, len(getbufline(winbufnr(w), l)[0]) + 1)
        let s .= get(names, synIDattr(win_execute(id, 'echon diff_hlID(' . l . ', ' . c . ')')->str2nr(), 'name'), '.')
      endfor
      call add(hl, s)
    endfor
    let folds = win_execute(id, 'for l in range(1, ' . n . ') | echon foldclosed(l) . ":" . foldlevel(l) . " " | endfor')
    let v = win_execute(id, 'echon string(winsaveview())')->eval()
    call add(r, [winbufnr(w), getwinvar(w, '&diff'), getwinvar(w, '&scb'), getwinvar(w, '&crb'), getwinvar(w, '&wrap'),
          \ getwinvar(w, '&fdm'), getwinvar(w, '&fdc'), getwinvar(w, '&fen'), getwinvar(w, '&fdl'), fill, hl, folds,
          \ getcurpos(id)[1:2], v.topline, v.topfill])
  endfor
  echo winnr() &sbo
  for x in r
    echo x
  endfor
endfunction'''
END = "call DiffState()"

WORDS = ["foo", "bar", "baz", "qux", "x", "  foo", "foo bar", "foo  bar", "Foo", "", "\tbaz", "bar baz qux", "abc", "abd",
         "héllo", "hello", "a b c", "a c b", "zz"]


def lines(rng, n):
    return [rng.choice(WORDS) for _ in range(n)]


def edit(rng, a):
    b = list(a)
    for _ in range(rng.randint(0, 5)):
        op = rng.random()
        i = rng.randint(0, len(b))
        if op < 0.3 and b:
            del b[min(i, len(b) - 1)]
        elif op < 0.6:
            b.insert(i, rng.choice(WORDS))
        elif b:
            j = min(i, len(b) - 1)
            b[j] = rng.choice(WORDS)
    return b


def vim_list(ls):
    return "[" + ", ".join("'" + l.replace("'", "''") + "'" for l in ls) + "]"


def setup(texts, vertical=True):
    """One window per text, each in diff mode."""
    cmds = ["set lines=30 columns=100", "call setline(1, %s)" % vim_list(texts[0]), "diffthis"]
    for t in texts[1:]:
        cmds += ["vnew" if vertical else "new", "call setline(1, %s)" % vim_list(t), "diffthis"]
    return cmds


A = ["one", "two", "three", "four", "five", "six", "seven", "eight", "nine", "ten"]
B = ["one", "TWO", "three", "five", "six", "six and a half", "seven", "eight", "nine", "ten", "eleven"]
C = ["zero", "one", "two", "three", "four", "five", "seven", "eight", "nine", "ten"]

FIXED = [
    # the options and their values given back
    ["echo &diff &dip &dex"],
    ["diffthis", "echo &diff &scb &crb &wrap &fdm &fdc &fen &fdl &sbo"],
    ["set scb wrap fdm=indent fdc=1 nofen fdl=3", "diffthis", "diffoff", "echo &diff &scb &crb &wrap &fdm &fdc &fen &fdl &sbo"],
    ["diffthis", "set fdm=marker", "diffoff", "echo &fdm &fen"],
    ["diffthis", "diffthis", "diffoff", "echo &scb &wrap &fdm"],
    ["set dip=filler,context:3,iblank,icase,iwhite,iwhiteall,iwhiteeol,horizontal,closeoff,hiddenoff,foldcolumn:4,followwrap,internal,indent-heuristic,algorithm:patience,inline:word,linematch:10", "echo &dip"],
    ["set dip=horizontal,vertical"],
    ["set dip=algorithm:foo"],
    ["set dip=inline:foo"],
    ["set dip=context:"],
    ["set dip=foo"],
    ["set dip=foldcolumn:5", "diffthis", "echo &fdc"],
    ["set dip+=followwrap", "set nowrap", "diffthis", "echo &wrap", "set wrap", "diffoff", "echo &wrap"],
    ["diffupdate", "diffget", "diffput"],
    ["diffthis", "diffget"],
    ["diffthis", "new", "diffthis", "diffget 99"],
    ["diffthis", "new", "diffthis", "new", "diffget 1"],
    # two buffers
    setup([A, B]),
    setup([A, B], False),
    setup([A, B, C]),
    setup([A, []]),
    setup([[], B]),
    setup([A, A]),
    setup([A, B]) + ["normal! gg]c"],
    setup([A, B]) + ["normal! gg2]c"],
    setup([A, B]) + ["normal! G[c"],
    setup([A, B]) + ["normal! G3[c"],
    setup([A, B]) + ["normal! gg99]c"],
    setup([A, B]) + ["normal! 2Gdo"],
    setup([A, B]) + ["normal! 2Gdp"],
    setup([A, B]) + ["normal! 4Gdo"],
    setup([A, B]) + ["normal! Gdo"],
    setup([A, B]) + ["%diffget"],
    setup([A, B]) + ["%diffput"],
    setup([A, B]) + ["2,6diffget"],
    setup([A, B]) + ["3,4diffput"],
    setup([A, B, C]) + ["diffget"],
    setup([A, B, C]) + ["diffget 1"],
    setup([A, B, C]) + ["diffput 2"],
    setup([A, B]) + ["normal! 3Gdd"],
    setup([A, B]) + ["normal! 3Goinserted"],
    setup([A, B]) + ["normal! ggOtop"],
    setup([A, B]) + ["normal! 2GccTWO"],
    setup([A, B]) + ["normal! 2GccTWO", "diffupdate"],
    setup([A, B]) + ["normal! Gdd"],
    setup([A, B]) + ["normal! ggdG"],
    setup([A, B]) + ["undo"],
    setup([A, B]) + ["normal! 2Gdo", "undo"],
    setup([A, B]) + ["diffoff"],
    setup([A, B]) + ["diffoff!"],
    setup([A, B]) + ["wincmd w", "diffoff"],
    setup([A, B]) + ["quit"],
    setup([A, B]) + ["set dip-=closeoff", "quit"],
    setup([A, B]) + ["hide"],
    setup([A, B]) + ["set dip+=hiddenoff", "hide"],
    setup([A, B]) + ["set dip-=filler"],
    setup([A, B]) + ["set dip=internal,filler,context:1"],
    setup([A, B]) + ["set dip+=icase"],
    setup([A, B]) + ["set dip+=iwhite"],
    setup([A, B]) + ["set dip+=iblank"],
    setup([A, B]) + ["set dip+=inline:simple"],
    setup([A, B]) + ["set dip+=inline:none"],
    setup([A, B]) + ["set dip+=inline:word"],
    setup([A, B]) + ["set dip-=linematch:40"],
    setup([A, B]) + ["set dip+=algorithm:histogram"],
    setup([A, B]) + ["normal! 8G", "wincmd w"],
    setup([A, B]) + ["normal! 8Gzt"],
    setup([A, B]) + ["exe \"normal! 5\\<C-E>\""],
    setup([A, B]) + ["set nodiff"],
    setup([A, B]) + ["wincmd w", "set nodiff", "wincmd w", "set diff"],
    ["call setline(1, %s)" % vim_list(A), "diffsplit", "call setline(1, %s)" % vim_list(B)],
    ["call setline(1, %s)" % vim_list(A), "set dip+=vertical", "diffsplit"],
    setup([A, B]) + ["enew", "echo &diff"],
    setup([["abc def ghi"], ["abc xyz ghi"]]),
    setup([["abc def ghi"], ["abc xyz ghi"]]) + ["set dip+=inline:word"],
    setup([["abc def ghi"], ["abc xyz ghi"]]) + ["set dip+=inline:simple"],
    setup([["abc def ghi"], ["abc def ghi jkl"]]),
    setup([["foo bar", "x"], ["foo  bar", "x"]]) + ["set dip+=iwhite"],
    setup([["foo bar   ", "x"], ["foo bar", "x"]]) + ["set dip+=iwhiteeol"],
    setup([["foo bar", "x"], ["foobar", "x"]]) + ["set dip+=iwhiteall"],
    setup([["Foo", "x"], ["foo", "x"]]) + ["set dip+=icase"],
    setup([["héllo wörld"], ["hello world"]]),
    setup([["a", "b", "c", "d", "e", "f"], ["a", "B", "c", "D", "e", "F"]]),
    setup([["a", "", "b"], ["a", "b"]]) + ["set dip+=iblank"],
]


def random_case(rng):
    n = rng.choice([2, 2, 2, 3])
    base = lines(rng, rng.randint(0, 12))
    texts = [base] + [edit(rng, base) for _ in range(n - 1)]
    cmds = []
    if rng.random() < 0.4:
        opts = rng.sample(["iwhite", "iwhiteall", "iwhiteeol", "icase", "iblank", "inline:simple", "inline:word", "inline:none",
                           "algorithm:patience", "algorithm:histogram", "algorithm:minimal", "context:2", "linematch:5"], rng.randint(1, 3))
        cmds.append("set dip+=" + ",".join(opts))
    if rng.random() < 0.2:
        cmds.append("set dip-=linematch:40")
    cmds += setup(texts, rng.random() < 0.8)
    for _ in range(rng.randint(0, 3)):
        r = rng.random()
        if r < 0.15:
            cmds.append("normal! %dG%s" % (rng.randint(1, 12), rng.choice(["do", "dp", "]c", "[c", "2]c"])))
        elif r < 0.3:
            cmds.append("wincmd w")
        elif r < 0.45:
            cmds.append("normal! %dG%s" % (rng.randint(1, 12), rng.choice(["dd", "ox", "Oy", "ccz", "J", "2dd", "yyp"])))
        elif r < 0.55:
            cmds.append("undo")
        elif r < 0.65:
            a = rng.randint(1, 8)
            cmds.append("%d,%d%s" % (a, a + rng.randint(0, 4), rng.choice(["diffget", "diffput"])))
        elif r < 0.75:
            cmds.append("diffupdate")
        elif r < 0.85:
            cmds.append("normal! %dGzt" % rng.randint(1, 12))
        else:
            cmds.append("call setline(%d, '%s')" % (rng.randint(1, 8), rng.choice(WORDS)))
    return cmds


def main():
    seed = int(sys.argv[1]) if len(sys.argv) > 1 else 1
    count = int(sys.argv[2]) if len(sys.argv) > 2 else 300
    rng = random.Random(seed)
    cases = FIXED + [random_case(rng) for _ in range(count)]
    out = []
    for c in cases:
        out.append("\n".join([STATE] + c + [END]))
    sys.stdout.write('\n"---\n'.join(out) + "\n")


if __name__ == "__main__":
    main()
