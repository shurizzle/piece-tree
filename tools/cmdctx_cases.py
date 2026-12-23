#!/usr/bin/env python3
"""Writes crates/rim/src/editor/script/cases/cmdctx.vim: for every Ex command of Neovim, command lines of many shapes whose
`getcompletiontype()` is recorded by `tools/vimscript_oracle.py`. One case per command."""
import pathlib
import re

ROOT = pathlib.Path(__file__).resolve().parent.parent
NAMES = ROOT / "crates/rim/src/editor/script/exnames.rs"
OUT = ROOT / "crates/rim/src/editor/script/cases/cmdctx.vim"
VARIANTS = [
    "{c}", "{c} ", "{c}! ", "{c}!", "{c} x", "{c} x ", "{c} x y", "{c} x y ", "{c}! x ", "{c} +", "{c} +1 ", "{c} +1", "{c} ++", "{c} ++a=b ",
    "{c} $", "{c} &", "{c} @", "{c} %", "{c} x|", "{c} x | e ", "{c} <buffer> ", "{c} <silent> x ", "{c} a\\ b ", "{c} \"a b ", "1,3{c} ",
    "{c} /x/ ", "{c} /x/ y", "{c} -", " :{c} ", "{c} g:", "{c} x=", "{c} no", "{c} \\ ", "{c} e ", "{c} ~", "{c} ./", "{c} 5 ",
]
EXTRA = [
    "", "e", "1", "1,3", "'a", "/x/", "/x/ e ", ":", "::e ", "2;3e ", "%e ", "\"", "\" e ", "|", "| e ", "e|", "e |e", "e | e | e ", "k", "ka", "kb ",
    "s", "sg", "sgi ", "s/a/b/", "s/a/b/g ", "&&", "&& ", "! ", "!!", "!ls", "!ls ", "<", "> ", "@", "@a", "#", "* ", "= ", "~", "Foo", "Foo ", "Foo x",
    "2match ", "3match ", "match", "2mat Foo ", "vim9cmd e ", "legacy e ", "uns e ", "verb 3 e ", "3verb e ", "tab 2 e ", "2tab e ", "sil! e ", "sil!e ",
]


OUT2 = ROOT / "crates/rim/src/editor/script/cases/cmdcmp.vim"
# The shapes typed at a real `:` prompt, for `getcmdcompltype()` and `getcmdcomplpat()`.
TYPED = ["{c} ", "{c} x", "{c} x ", "{c} x y", "{c}! x", "{c} +1 x", "{c} $H", "1,3{c} x", "{c} x|e y", "{c} x|", "{c} g:a", "{c} &l", "{c} x=y", "{c} /x/ e"]
TYPED_EXTRA = ["", "e", "e foo", "ec 'a", "ec \"a", "ec a|ec b", "set ft=", "set ts=", "set sw=4 ts=8 ", "let g:x = ", "let &l", "if ", "redir @", "w >> x", "r !l", "!ls x", "hi Normal guifg=", "sign define x texthl=Err", "au BufRead,Bu", "h ab", "b x", "e ~/", "e $HO", "e a\\ b", "filet ", "filetype plugin ", "filetype indent ", "filetype plugin indent ", "filetype indent plugin o", "filetype  plugin  ", "filetype plugin", "filetype pluginx ", "filetype detect "]


USER = """command -nargs=* -complete=file CF echo 1
command -nargs=* -complete=custom,F CC echo 1
command -nargs=* -complete=customlist,F CL echo 1
command -nargs=* -complete=command CM echo 1
command -nargs=* -complete=buffer CB echo 1
command -nargs=1 CN echo 1
command -nargs=* -complete=file CF2 echo 1
command -complete=option -nargs=+ CO echo 1
function! F(a, l, p)
  return ['x']
endfunction
for l in ['CF ', 'CF x', 'CF x y', 'CF! x', 'CC ', 'CC x', 'CL ', 'CL x y', 'CM ', 'CM e ', 'CM e x', 'CB ', 'CB x', 'CN ', 'CN x', 'CO ', 'CO x y', 'CF x|', 'CF x|e ', 'CF "a', 'Ca ', 'C', 'CF2 ', 'CFX ', 'silent CF ', '1,3CF ', 'CF a\\ b']
  echo string(l) getcompletiontype(l)
endfor"""


def typed_cases(names):
    out = []
    pre = "let g:r = []\nfunction! Cap()\n  call add(g:r, [getcmdtype(), getcmdline(), getcmdpos(), getcmdcompltype(), getcmdcomplpat()])\n  return ''\nendfunction\ncnoremap <expr> <F2> Cap()\n"
    # The `:menu` commands, whose pattern depends on the menus there are, are left out (limitations.md).
    names = [n for n in names if not n.endswith("menu") and n not in ("popup", "menutranslate")]
    groups = [[v.format(c=n) for v in TYPED] for n in names] + [TYPED_EXTRA]
    for lines in groups:
        body = ", ".join("'" + l.replace("'", "''") + "'" for l in lines)
        out.append(pre + "for l in [%s]\n  silent call feedkeys(':' . l . \"\\<F2>\\<Esc>\", 'tx')\nendfor\nfor r in g:r\n  echo string(r)\nendfor" % body)
    return out


# `vim.pack` is out of scope for rim (AGENTS.md): its commands get no cases.
SKIP = {"packdel", "packupdate"}


def main():
    names = [n for n in re.findall(r'"([^"]+)"', NAMES.read_text()) if n not in SKIP]
    cases = []
    for n in names:
        lines = [v.format(c=n) for v in VARIANTS]
        cases.append(lines)
    cases.append(EXTRA)
    out = []
    for lines in cases:
        body = ", ".join("'" + l.replace("'", "''") + "'" for l in lines)
        out.append("for l in [%s]\n  echo string(l) getcompletiontype(l)\nendfor" % body)
    out.append(USER)
    OUT.write_text('\n"---\n'.join(out) + "\n")
    OUT2.write_text('\n"---\n'.join(typed_cases(names)) + "\n")
    print(len(out), "cases")


if __name__ == "__main__":
    main()
