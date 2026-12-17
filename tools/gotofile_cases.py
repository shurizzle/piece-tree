#!/usr/bin/env python3
"""Writes the corpus `gotofile`: `gf`, `gF`, `[f`, `]f`, their Visual forms, `CTRL-W f`, `CTRL-W F`, `CTRL-W CTRL-F`, `:find`,
`:sfind`, 'includeexpr', 'findfunc', 'switchbuf' (`useopen` with `:sbuffer` and `CTRL-W f`), 'winfixbuf' with them, and the options a
modeline may not set (`E520`, `E992`, 'modelineexpr'): fixed cases, then random ones.

Usage: python3 -I tools/gotofile_cases.py [seed] [count] > crates/rim/src/editor/script/cases/gotofile.vim (seed 1, 150 random
cases), then record it with `tools/vimscript_oracle.py`. Every case runs in a directory of its own (`CWD_CORPORA`).
"""
import random
import sys

# The files: names on their lines for `gf`; `sub/` and `other/` both hold an `s.x` for the counts.
LINES = ["b.x", "see b.x line 3", "b.x:2", "b.x(3)", "sub/s.x", "s.x", "d.x", "./s.x", "b", "nosuch.x", "  ", "file:/x/b.x", "xs.x",
         "a.x b.x"]
FILES = ("call mkdir('sub/deep', 'p') | call mkdir('other', 'p') | "
         "for f in ['a.x', 'b.x', 'sub/s.x', 'sub/deep/d.x', 'other/s.x', 'other/o.y'] | "
         f"call writefile(['l1 ' . f] + {LINES!r}, f) | endfor")
STATE = ("echo bufname() line('.') col('.') winnr() winnr('$') map(range(1, winnr('$')), {_, w -> bufname(winbufnr(w))})"
         " mode() &modified")
JUMPS = "echo map(getjumplist()[0], {_, j -> [bufname(j.bufnr), j.lnum]})"


def line(text):
    """The number of the line of `a.x` that holds `text`."""
    return LINES.index(text) + 2


FIXED = [
    # `gf`
    ["e a.x", f"{line('b.x')}", "normal gf"],
    ["e a.x", f"{line('see b.x line 3')}", "normal gf"],
    ["e a.x", f"{line('see b.x line 3')}", "normal gF"],
    ["e a.x", f"{line('b.x:2')}", "normal gF"],
    ["e a.x", f"{line('b.x(3)')}", "normal gF"],
    ["e a.x", f"{line('b.x(3)')}", "normal! 0gF"],
    ["e a.x", f"{line('a.x b.x')}", "normal! $gf"],
    ["e a.x", f"{line('a.x b.x')}", "normal! 0gf"],
    ["e a.x", f"{line('  ')}", "normal gf"],
    ["e a.x", f"{line('nosuch.x')}", "normal gf"],
    ["e a.x", f"{line('s.x')}", "normal gf"],
    ["e a.x", f"{line('s.x')}", "set path=sub,other", "normal gf"],
    ["e a.x", f"{line('s.x')}", "set path=sub,other", "normal 2gf"],
    ["e a.x", f"{line('s.x')}", "set path=sub,other", "normal 3gf"],
    ["e a.x", f"{line('d.x')}", "set path=sub/**", "normal gf"],
    ["e a.x", f"{line('b')}", "normal gf"],
    ["e a.x", f"{line('b')}", "set sua=.x", "normal gf"],
    ["e a.x", f"{line('file:/x/b.x')}", "normal gf"],
    ["e a.x", f"{line('file:/x/b.x')}", "echo expand('<cfile>')"],
    ["e sub/s.x", f"{line('./s.x')}", "normal gf"],
    ["e a.x", f"{line('./s.x')}", "normal gf"],
    ["e a.x", f"{line('b.x')}", "normal [f"],
    ["e a.x", f"{line('b.x')}", "normal ]f"],
    ["e a.x", f"{line('b.x')}", "call setline(1, 'changed')", "normal gf"],
    ["e a.x", f"{line('b.x')}", "call setline(1, 'changed')", "set hidden", "normal gf"],
    ["e a.x", f"{line('b.x')}", "split", "call setline(1, 'changed')", "normal gf"],
    ["e a.x", f"{line('b.x')}", "set wfb", "normal gf"],
    ["e a.x", f"{line('b.x')}", "normal gf", "normal gf"],
    ["e a.x", f"{line('b.x')}", "normal gf", "exe \"normal \\<C-O>\""],
    # 'includeexpr'
    ["e a.x", f"{line('xs.x')}", "set inex=substitute(v:fname,'^x','sub/','')", "normal gf"],
    ["e a.x", f"{line('b.x')}", "set inex=execute('let\\ g:seen\\ =\\ v:fname')[-1:]", "normal gf", "echo g:seen v:fname"],
    ["e a.x", f"{line('xs.x')}", "set inex=nosuch", "normal gf"],
    ["e a.x", f"{line('xs.x')}", "set inex=[v:fname]", "normal gf"],
    ["e a.x", f"{line('xs.x')}", "set inex=1.5", "normal gf"],
    ["e a.x", f"{line('xs.x')}", "set inex=setline(1,'x')", "normal gf"],
    ["e a.x", f"{line('xs.x')}", "set inex=v:fname[1:]", "set path=sub", "normal gf"],
    ["e a.x", "setlocal inex=v:fname[1:]", "echo &inex &l:inex &g:inex", "e b.x", "echo &inex"],
    # Visual mode
    ["e a.x", f"{line('b.x')}", "normal! 0v2lgf"],
    ["e a.x", f"{line('b.x:2')}", "normal! 0v2lgF"],
    ["e a.x", f"{line('b.x:2')}", "normal! 0v2lgf"],
    ["e a.x", f"{line('b.x')}", "normal! 0vjgf"],
    ["e a.x", f"{line('b.x')}", "normal! Vgf"],
    ["e a.x", f"{line('a.x b.x')}", "normal! $v2hgf"],
    ["e a.x", f"{line('a.x b.x')}", "set selection=exclusive", "normal! 0v3lgf"],
    ["e a.x", f"{line('xs.x')}", "set path=sub", "normal! 0lv2lgf"],
    ["e a.x", f"{line('b.x')}", "exe \"normal! 0v2l\\<C-W>f\""],
    ["e a.x", f"{line('b.x')}", "normal! 0v2l]f"],
    # `CTRL-W f`
    ["e a.x", f"{line('b.x')}", "wincmd f"],
    ["e a.x", f"{line('b.x')}", "exe \"normal \\<C-W>f\""],
    ["e a.x", f"{line('b.x')}", "exe \"normal \\<C-W>\\<C-F>\""],
    ["e a.x", f"{line('b.x:2')}", "wincmd F"],
    ["e a.x", f"{line('nosuch.x')}", "wincmd f"],
    ["e a.x", f"{line('s.x')}", "set path=sub,other", "exe \"normal 2\\<C-W>f\""],
    ["e a.x", f"{line('b.x')}", "split b.x", "wincmd w", "wincmd f"],
    ["e a.x", f"{line('b.x')}", "split b.x", "wincmd w", "set swb=useopen", "wincmd f"],
    ["e a.x", f"{line('b.x:2')}", "split b.x", "wincmd w", "set swb=usetab", "wincmd F"],
    ["e a.x", f"{line('b.x')}", "set wfb", "wincmd f", "echo &wfb"],
    ["e a.x", f"{line('b.x')}", "call setline(1, 'changed')", "wincmd f"],
    ["e a.x", f"{line('b.x')}", "set swb=useopen", "wincmd f"],
    ["e a.x", f"{line('b.x')}", "set swb=useopen", "call setline(1, 'changed')", "wincmd f"],
    # 'switchbuf' with `:sbuffer`
    ["e a.x", "split b.x", "wincmd w", "sbuffer b.x"],
    ["e a.x", "split b.x", "wincmd w", "set swb=useopen", "sbuffer b.x"],
    ["e a.x", "split b.x", "set swb=useopen", "sbuffer b.x"],
    ["e a.x", "badd b.x", "set swb=useopen", "sbuffer b.x"],
    ["e a.x", "split b.x", "wincmd w", "set swb=useopen,split", "sbnext"],
    ["set swb=nosuch"],
    ["set swb=useopen,vsplit,uselast", "echo &swb", "set swb+=newtab", "echo &swb"],
    # `:find` and `:sfind`
    ["find b.x"],
    ["find nosuch.x"],
    ["find"],
    ["find s.x"],
    ["set path=sub,other", "find s.x"],
    ["set path=sub,other", "2find s.x"],
    ["set path=sub,other", "3find s.x"],
    ["set path=sub,other", "find 2 s.x"],
    ["set path=sub/**", "find d.x"],
    ["set path=sub/**", "find d"],
    ["set path=sub/**", "set sua=.x", "find d"],
    ["find +3 b.x"],
    ["find ++ff=unix b.x"],
    ["find b.x | echo 'after'"],
    ["e a.x", "call setline(1, 'changed')", "find b.x"],
    ["e a.x", "call setline(1, 'changed')", "find! b.x"],
    ["e a.x", "set wfb", "find b.x"],
    ["e a.x", "set wfb", "find! b.x"],
    ["e a.x", "set wfb", "sfind b.x"],
    ["sfind b.x"],
    ["5sfind b.x"],
    ["set path=sub,other", "2sfind s.x"],
    ["sfind nosuch.x"],
    ["sfind +2 b.x"],
    ["e sub/s.x", "find ./s.x"],
    ["e sub/s.x", "find ../b.x"],
    ["fin b.x"],
    ["sf b.x"],
    ["e a.x", "find a.x"],
    # 'findfunc'
    ["func FF(arg, cmdcomplete)\n  echo 'FF' a:arg a:cmdcomplete\n  return ['b.x', 'a.x']\nendfunc", "set ffu=FF", "find x"],
    ["func FF(arg, cmdcomplete)\n  return ['b.x', 'a.x']\nendfunc", "set ffu=FF", "2find x"],
    ["func FF(arg, cmdcomplete)\n  return ['b.x', 'a.x']\nendfunc", "set ffu=FF", "3find x"],
    ["func FF(arg, cmdcomplete)\n  return []\nendfunc", "set ffu=FF", "find x"],
    ["func FF(arg, cmdcomplete)\n  return 'b.x'\nendfunc", "set ffu=FF", "find x"],
    ["func FF(arg, cmdcomplete)\n  return [1, 'b.x']\nendfunc", "set ffu=FF", "find x"],
    ["func FF(arg, cmdcomplete)\n  throw 'oops'\nendfunc", "set ffu=FF", "find x"],
    ["set ffu=nosuch", "find x"],
    ["set ffu={a,c->[a]}", "find b.x", "echo &ffu"],
    ["set ffu={a,c->[a]}", "sfind b.x"],
    ["func FF(arg, cmdcomplete)\n  return ['a.x']\nendfunc", "setlocal ffu=FF", "echo &ffu &l:ffu &g:ffu", "find b.x", "setlocal ffu=",
     "find b.x"],
    ["func FF(arg, cmdcomplete)\n  return ['a.x']\nendfunc", "setglobal ffu=FF", "echo &ffu &l:ffu &g:ffu", "find b.x"],
    ["func FF(arg, cmdcomplete)\n  call setline(1, 'x')\n  return ['b.x']\nendfunc", "set ffu=FF", "find x"],
    ["func FF(arg, cmdcomplete)\n  return ['b.x']\nendfunc", "set ffu=function('FF')", "find x", "echo &ffu"],
    ["sandbox set ffu=x"],
    # modelines
    ["call writefile(['vim: set fde=1 sw=3:'], 'm.x')", "e m.x", "echo &fde &sw"],
    ["call writefile(['vim: set sw=3 fde=1:'], 'm.x')", "e m.x", "echo &fde &sw"],
    ["call writefile(['vim: set ffu=FF:'], 'm.x')", "e m.x", "echo &ffu"],
    ["call writefile(['vim: set inex=1:'], 'm.x')", "e m.x", "echo &inex"],
    ["call writefile(['vim: set stl=x:'], 'm.x')", "e m.x", "echo &l:stl"],
    ["call writefile(['vim: set cpt=.:'], 'm.x')", "e m.x", "echo &cpt"],
    ["call writefile(['vim: set mle:'], 'm.x')", "e m.x", "echo &mle"],
    ["set mle", "call writefile(['vim: set fde=1 inex=2:'], 'm.x')", "e m.x", "echo &fde &inex"],
    ["set mle", "call writefile(['vim: set inex=writefile([],\\'w.x\\'):', 'b.x'], 'm.x')", "e m.x", "2", "normal gf",
     "echo filereadable('w.x')"],
    ["set mle", "call writefile(['vim: set inex=writefile([],\\'w.x\\'):', 'b.x'], 'm.x')", "e m.x", "2",
     "setlocal inex=writefile([],'w.x')", "normal gf", "echo filereadable('w.x')"],
    ["set inex=writefile([],'w.x')", "e a.x", f"{line('xs.x')}", "sandbox normal gf", "echo filereadable('w.x')"],
    ["set mle?", "set nomle", "echo &mle"],
    # the completion of `:find` ('path', `uniquefy_paths`) and of 'findfunc'
    ["echo filter(getcompletion('find ', 'cmdline'), {_, v -> v !~# '^\\(case\\.vim\\|out\\.txt\\)$'})"],
    ["set path=,,", "echo filter(getcompletion('find ', 'cmdline'), {_, v -> v !~# '^\\(case\\.vim\\|out\\.txt\\)$'})"],
    ["set path=sub,other", "echo getcompletion('find s', 'cmdline')"],
    ["set path=sub,other", "echo getcompletion('find ', 'cmdline')"],
    ["set path=sub/**", "echo getcompletion('find ', 'cmdline')"],
    ["set path=sub/**,other", "echo getcompletion('find **/', 'cmdline')"],
    ["set path=sub/**,other", "echo getcompletion('find **/s', 'cmdline')"],
    ["set path=sub/**", "echo getcompletion('find d', 'cmdline')"],
    ["set path=.,,sub", "e sub/s.x", "echo filter(getcompletion('find ', 'cmdline'), {_, v -> v !~# '^\\(case\\.vim\\|out\\.txt\\)$'})"],
    ["set path=.,,sub", "e sub/deep/d.x", "echo filter(getcompletion('find ', 'cmdline'), {_, v -> v !~# '^\\(case\\.vim\\|out\\.txt\\)$'})"],
    ["set path=sub,other", "echo getcompletion('s', 'file_in_path')"],
    ["set path=sub,other", "echo getcompletion('S', 'file_in_path')"],
    ["set path=sub,other", "echo getcompletion('deep/', 'file_in_path')"],
    ["set path=sub,other", "echo getcompletion('./s', 'file_in_path')"],
    ["set path=sub,other", "echo getcompletion('/nosuch', 'file_in_path')"],
    ["set path=sub,other", "set wildignore=*.y", "echo getcompletion('', 'file_in_path')"],
    ["set path=sub,other", "set suffixes=.x", "echo getcompletion('', 'file_in_path')"],
    ["set path=sub,other", "set suffixes=.x", "echo getcompletion('', 'file_in_path', 1)"],
    ["set path=sub,other", "set wildignore=*.y", "echo getcompletion('', 'file_in_path', 1)"],
    ["set path=sub,other", "echo getcompletion('find! s', 'cmdline') getcompletion('sfind s', 'cmdline') getcompletion('2find s', 'cmdline')"],
    ["set path=sub,other,", "echo getcompletion('find s', 'cmdline')"],
    ["set path=sub,sub/deep", "echo getcompletion('find ', 'cmdline')"],
    ["set cdpath=sub,other", "echo getcompletion('', 'dir_in_path') getcompletion('d', 'dir_in_path') getcompletion('cd ', 'cmdline')"],
    ["set cdpath=,,sub", "echo getcompletion('', 'dir_in_path')"],
    ["func FF(a, c)\n  echo a:a a:c\n  return ['zz', 1, 'yy']\nendfunc", "set ffu=FF",
     "echo getcompletion('find x', 'cmdline') getcompletiontype('find x') getcompletiontype('sfind x') getcompletion('x', 'file_in_path')"],
    ["func FF(a, c)\n  return 'x'\nendfunc", "set ffu=FF", "echo getcompletion('find x', 'cmdline')"],
    ["set ffu={a,c->[a.'1',a.'2']}", "echo getcompletion('find a\\ b', 'cmdline') getcompletion('find a b', 'cmdline')"],
    ["set ffu={a,c->[a]}", "command -complete=file_in_path -nargs=1 F echo", "echo getcompletiontype('F x') getcompletion('F b', 'cmdline')"],
    ["set ffu={a,c->[a]}", "echo getcompletion('find $HOM', 'cmdline')"],
]

rng = random.Random(int(sys.argv[1]) if len(sys.argv) > 1 else 1)
SETUP = ["", "", "set hidden", "split", "set path=sub,other", "set path=sub/**", "set sua=.x", "call setline(1, 'changed')",
         "set inex=v:fname[1:]", "set swb=useopen", "set wfb", "split b.x", "set selection=exclusive"]
CMDS = ["normal gf", "normal gF", "normal {n}gf", "normal ]f", "wincmd f", "wincmd F", "exe \"normal {n}\\<C-W>f\"",
        "normal! 0v{n}lgf", "normal! $v{n}hgF", "normal! Vgf", "find {name}", "{n}find {name}", "find! {name}", "sfind {name}",
        "{n}sfind {name}", "sbuffer b.x", "normal! {n}wgf"]
NAMES = ["b.x", "s.x", "d.x", "b", "nosuch.x", "./s.x", "o.y", "sub/s.x"]
random_cases = []
for _ in range(int(sys.argv[2]) if len(sys.argv) > 2 else 150):
    lines = [rng.choice(["e a.x", "e b.x", "e sub/s.x"]), f"{rng.randint(1, len(LINES) + 1)}"]
    lines += [s for s in rng.sample(SETUP, rng.randint(0, 2)) if s]
    for _ in range(rng.randint(1, 2)):
        lines.append(rng.choice(CMDS).format(n=rng.randint(1, 3), name=rng.choice(NAMES)))
    random_cases.append(lines)

out = []
for lines in FIXED + random_cases:
    out.append("\n".join([FILES, *lines, STATE, JUMPS]))
print('\n"---\n'.join(out))
