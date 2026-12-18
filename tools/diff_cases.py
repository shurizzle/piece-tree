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

PATCH = "call writefile(['--- a', '+++ b', '@@ -2 +2 @@', '-two', '+TWO', '@@ -9,0 +10 @@', '+added'], 'p.diff')"
# A 'shell' that throws away what `patch` says: it names the temp files.
PA = ["call writefile(['#!/bin/sh', 'shift', 'exec sh -c \"$1\" >/dev/null 2>&1'], 'q.sh')", "call setfperm('q.sh', 'rwxr-xr-x')",
      "let &shell = getcwd() . '/q.sh'", "set lines=30 columns=100", "call setline(1, %s)" % vim_list(A)]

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
    # 'diffanchors' and `anchor` in 'diffopt' (`parse_diffanchors`)
    ["set dia=1,/x/,$+1,'a,.-1,?y?+2,\\/,\\&", "echo &dia", "setlocal dia=3", "echo &l:dia &g:dia"],
    ["set dia=,1"], ["set dia=1,,2"], ["set dia=%"], ["set dia=\\x"], ["set dia=1x"], ["set dia=1,"], ["set dia='"],
    ["set dia=" + ",".join(str(i) for i in range(1, 22))], ["set dia=" + ",".join(str(i) for i in range(1, 21)), "echo &dia"],
    ["set dia=99999999999"], ["set dia=.+2147483647"], ["set dia=5+2147483646"],
    # `.`, `$` and an offset alone are the cursor line and the line count of the window that sets it
    setup([A, B]) + ["normal! 5G", "set dia=.+2147483642", "echo &dia"],
    setup([A, B]) + ["normal! 4G", "set dia=.+2147483642", "echo &dia"],
    setup([A, B]) + ["normal! 5G", "set dia=+2147483642", "echo &dia"],
    setup([A, B]) + ["set dia=$+2147483637", "echo &dia"],
    setup([A, B]) + ["set dia=$+2147483636", "echo &dia"],
    # `setbufvar()`: the window that shows the buffer, else the autocommand window (line 1)
    setup([A, B]) + ["normal! 5G", "wincmd w", "normal! 1G", "call setbufvar(winbufnr(winnr('#')), '&dia', '.+2147483642')",
                     "echo getbufvar(winbufnr(winnr('#')), '&dia')"],
    setup([A, B]) + ["normal! 5G", "wincmd w", "normal! 1G", "call setbufvar(winbufnr(winnr('#')), '&dia', '.+2147483641')",
                     "echo getbufvar(winbufnr(winnr('#')), '&dia')"],
    setup([A, B]) + ["normal! 5G", "badd zz", "call setbufvar('zz', '&dia', '.+2147483646')", "echo getbufvar('zz', '&dia')"],
    setup([A, B]) + ["normal! 5G", "badd zz", "call setbufvar('zz', '&dia', '.+2147483645')", "echo getbufvar('zz', '&dia')"],
    setup([A, B]) + ["set dip+=anchor"],
    setup([A, B]) + ["set dip+=anchor", "set dia=/five/"],
    setup([A, B]) + ["set dip+=anchor", "set dia=/five/,/eight/"],
    setup([A, B]) + ["set dia=/five/", "set dip+=anchor"],
    setup([A, B]) + ["set dip+=anchor", "setlocal dia=7", "wincmd w", "setlocal dia=5"],
    setup([A, B]) + ["set dip+=anchor", "setlocal dia=7,3", "wincmd w", "setlocal dia=5"],
    setup([A, B]) + ["set dip+=anchor", "setlocal dia=7", "wincmd w", "setlocal dia=5", "set dip-=anchor"],
    setup([A, B]) + ["set dip+=anchor", "set dia=/zzz/"],
    setup([A, B]) + ["set dip+=anchor", "set dia=99"],
    setup([A, B]) + ["set dip+=anchor", "set dia=$+1"],
    setup([A, B]) + ["set dip+=anchor", "set dia=1"],
    setup([A, B]) + ["set dip+=anchor", "normal! 4G", "wincmd w", "normal! 6G", "set dia=."],
    setup([A, B]) + ["set dip+=anchor", "normal! 4Gma", "wincmd w", "normal! 6Gma", "set dia='a"],
    setup([A, B]) + ["set dip+=anchor", "set dia='z"],
    setup([A, B]) + ["let @/ = 'one'", "set hls", "nohlsearch", "set dip+=anchor", "set dia=/five/", "echo @/ v:hlsearch v:searchforward"],
    setup([A, B]) + ["set dip+=anchor", "set dia=/five/", "normal! 2G]c"],
    setup([A, B]) + ["set dip+=anchor", "set dia=/five/", "%diffget"],
    setup([A, B]) + ["set dip+=anchor", "set dia=/five/", "normal! 3Gdd"],
    setup([A, B, C]) + ["set dip+=anchor", "set dia=/seven/"],
    setup([A, B]) + ["set dip+=anchor,linematch:30", "set dia=/five/"],
    setup([A, B]) + ["set dip-=closeoff dip-=hiddenoff dip+=anchor", "hide", "set dia=1"],
    setup([A, B]) + ["set dip+=anchor", "set dia=/five/", "echo diff_filler(4) diff_filler(5)"],
    # the external diff and 'diffexpr' (`diff_file`, `check_external_diff`, `eval_diff`)
    setup([A, B]) + ["set dip-=internal"],
    setup([A, B], False) + ["set dip-=internal dip+=iwhite,icase"],
    setup([A, B, C]) + ["set dip-=internal"],
    setup([A, []]) + ["set dip-=internal"],
    setup([A, B]) + ["set dip-=internal", "normal! 2Gdo"],
    setup([A, B]) + ["set dip-=internal", "set dip+=anchor", "set dia=/five/"],
    ["function! MyDiff()", "  call system('diff -a ' . v:fname_in . ' ' . v:fname_new . ' > ' . v:fname_out)", "endfunction",
     "set diffexpr=MyDiff()"] + setup([A, B]) + ["echo v:fname_in v:fname_new v:fname_out"],
    ["function! MyDiff()", "  call system('diff -U0 ' . v:fname_in . ' ' . v:fname_new . ' > ' . v:fname_out)", "endfunction",
     "set diffexpr=MyDiff()"] + setup([A, B, C]),
    ["function! MyDiff()", "endfunction", "set diffexpr=MyDiff()"] + setup([A, B]),
    ["set diffexpr=Nope()"] + setup([A, B]),
    ["let g:n = []", "au FilterWritePre * call add(g:n, [expand('<abuf>'), &ff])", "au FilterWritePost * call add(g:n, 'post')",
     "set dip-=internal"] + setup([A, B]) + ["echo g:n"],
    ["let g:n = 0", "au FilterWritePre * let g:n += 1"] + setup([A, B]) + ["echo g:n"],
    ["set dip-=internal"] + setup([["a", "b"], ["a", "b"]]) + ["set noeol nofixeol", "diffupdate"],
    # 'shellredir': a format with `%s` (`%%` is `%`), else the name follows it
    ["echo &srr", "set dip-=internal srr=>%s"] + setup([A, B]),
    ["set dip-=internal srr=>"] + setup([A, B]),
    ["set dip-=internal srr=>%s\\ 2>&1\\ #%%"] + setup([A, B]),
    # `:diffpatch` (`ex_diffpatch`, 'patchexpr')
    PA + ["file a.txt", PATCH, "diffpatch p.diff", "echo bufname() winnr('$') &diff &l:fdm getline(1, '$')"],
    PA + [PATCH, "diffpatch p.diff", "echo bufname() =~ '^/' winnr('$')"],
    PA + ["file a.txt", "set dip+=vertical", PATCH, "diffpatch p.diff"],
    PA + ["file a.txt", "diffpatch nothere.diff", "echo winnr('$')"],
    PA + ["set nomodifiable", PATCH, "diffpatch p.diff"],
    PA + ["file a.txt", PATCH, "function! MyPatch()", "  call writefile(readfile(v:fname_in) + [fnamemodify(v:fname_diff, ':t')], v:fname_out)",
          "endfunction", "set patchexpr=MyPatch()", "diffpatch p.diff", "echo v:fname_diff getline(1, '$')"],
    PA + ["file a.txt", "function! MyPatch()", "endfunction", "set patchexpr=MyPatch()", "diffpatch p.diff"],
    ["let g:n = []", "au FilterWritePre * call add(g:n, [expand('<abuf>'), &ff])", "au BufRead * call add(g:n, 'read')"] + PA
    + ["file a.txt", "set ff=dos", PATCH, "set patchexpr=writefile(readfile(v:fname_in,'b'),v:fname_out,'b')", "diffpatch p.diff",
       "echo g:n &ff"],
    PA + ["file a.txt", PATCH, "tab diffpatch p.diff", "echo tabpagenr('$')"],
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
