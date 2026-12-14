#!/usr/bin/env python3
"""Writes the corpus `keymap` (what 'keymap', `:loadkeymap` and 'arabic' do) to stdout, as `crates/rim/src/editor/script/cases/keymap.vim`;
record it with `tools/vimscript_oracle.py`.

Usage: python3 -I tools/keymap_cases.py > crates/rim/src/editor/script/cases/keymap.vim
The keymaps are the ones of `crates/rim/runtime/keymap/` (the ones of Neovim's runtime that are UTF-8).
"""
import pathlib
import random

ROOT = pathlib.Path(__file__).resolve().parent.parent / "crates" / "rim" / "runtime" / "keymap"
DUMP = ["function! Mode() abort", "  redraw", "  return join(map(range(1, 40), 'screenstring(&lines, v:val)'), '')", "endfunction"]


def keys_of(name):
    """The `from` side of the first entries of keymap `name` (the file it sources when it is only that)."""
    text = (ROOT / (name + ".vim")).read_text()
    for l in text.splitlines():
        if l.startswith("source <sfile>:p:h/"):
            return keys_of(l.split("/")[-1][:-4])
    out, loading = [], False
    for l in text.splitlines():
        if l.strip() == "loadkeymap":
            loading = True
        elif loading and l.strip() and not l.startswith('"'):
            f = l.split()[0]
            if len(f) == 1 and f.isalpha() or f in ["<Space>", "<Tab>"]:
                out.append(f)
    return out


def q(s):
    return "'" + s.replace("'", "''") + "'"


def main():
    rnd = random.Random(67)
    cases = []
    names = ["russian-jcuken", "greek_utf-8", "hebrew_utf-8", "arabic", "arabic_utf-8", "dvorak", "german-qwertz", "bulgarian-phonetic",
             "ukrainian-jcuken", "polish-slash_utf-8", "turkish-q", "persian", "kana", "pinyin", "czech_utf-8", "magyar_utf-8", "serbian_utf-8"]
    names = [n for n in names if (ROOT / (n + ".vim")).exists()]
    for name in names:
        keys = keys_of(name) or list("abcdefghijklmnopqrstuvwxyz")
        for variant in range(5):
            b = DUMP + ["let g:r = []", "set nonu"]
            typed = "".join(rnd.choice(keys) if rnd.random() < 0.85 else " " for _ in range(rnd.randint(4, 14))).replace("<Space>", " ")
            b.append("set kmp=" + name)
            b.append("call add(g:r, [&kmp, &iminsert, &imsearch, get(b:, 'keymap_name', '-')])")
            kind = variant
            if kind == 0:
                b.append('call feedkeys("i" . %s . "\\<Esc>", \'xt\')' % q(typed.replace("<", " ")))
            elif kind == 1:
                b.append('call feedkeys("i\\<C-^>x\\<C-^>" . %s . "\\<Esc>", \'xt\')' % q(typed.replace("<", " ")))
            elif kind == 2:
                b.append('call feedkeys("i" . %s . "\\<CR>" . %s . "\\<Esc>", \'xt\')' % (q(typed.replace("<", " ")), q(typed[::-1].replace("<", " "))))
                b.append("call add(g:r, getline(1, '$'))")
            elif kind == 3:
                b.append('call feedkeys("/" . %s . "\\<Esc>", \'xt\')' % q(typed.replace("<", " ")))
                b.append("call add(g:r, [@/, histget('/')])")
            else:
                b.append('call feedkeys("A" . %s . "\\<Esc>", \'xt\')' % q(typed.replace("<", " ")))
                b.append("call add(g:r, getline(1, '$'))")
            b.append("call add(g:r, getline(1, '$'))")
            b.append("call add(g:r, [&iminsert, &imsearch, maparg(%s, 'i'), maparg(%s, 'l'), len(split(execute('lmap'), \"\\n\"))])" % (q(keys[0] if keys else "a"), q(keys[0] if keys else "a")))
            b.append("set kmp=")
            b.append("call add(g:r, [&kmp, &iminsert, &imsearch, exists('b:keymap_name'), len(split(execute('lmap'), \"\\n\"))])")
            b.append("echo g:r")
            cases.append("\n".join(b))
    # errors and the options
    cases.append("\n".join(["set kmp=nonexistentxyz", "echo &kmp &iminsert", "set kmp=bad/name", "echo &kmp", "set kmp=russian-jcuken", "echo &kmp &iminsert &imsearch",
                            "set kmp=nonexistentxyz", "echo &kmp &iminsert", "setlocal kmp=", "echo &kmp &iminsert &imsearch", "set kmp&", "echo &kmp",
                            "set imsearch=0 kmp=greek_utf-8", "echo &iminsert &imsearch", "set kmp=", "echo &iminsert &imsearch"]))
    cases.append("\n".join(["echo execute('loadkeymap')", "silent! loadkeymap", "echo v:errmsg"]))
    # a keymap of the script itself
    cases.append("\n".join(["let g:lines = ['\"a comment', '', 'a  x', 'b\\ty  \"after', 'cc  yy', 'e   z   w']", "call writefile(['let b:keymap_name = \"mine\"', 'loadkeymap'] + g:lines, 'mine.vim')",
                            "call mkdir('keymap', 'p')", "call rename('mine.vim', 'keymap/mine.vim')", "set rtp=.", "set kmp=mine", "echo &kmp get(b:, 'keymap_name', '-') &iminsert",
                            "echo execute('lmap')", "call feedkeys(\"iabcde\\<Esc>\", 'xt')", "echo getline(1)", "set kmp=", "echo execute('lmap')", "call delete('keymap', 'rf')"]))
    # a global 'keymap': a buffer made after it loads the keymap when it is entered
    for name in ["russian-jcuken", "greek_utf-8", "arabic", "dvorak"]:
        keys = keys_of(name) or list("abcdefghijklmnopqrstuvwxyz")
        typed = "".join(rnd.choice(keys) for _ in range(rnd.randint(3, 8))).replace("<Space>", " ").replace("<", " ")
        for how in ["enew", "new", "vnew", "enew!"]:
            b = DUMP + ["let g:r = []", "set nonu", "setglobal kmp=" + name,
                        "call add(g:r, [&kmp, &g:kmp, &iminsert, len(split(execute('lmap'), \"\\n\")), get(b:, 'keymap_name', '-')])",
                        how,
                        "call add(g:r, [&kmp, &g:kmp, &iminsert, &imsearch, len(split(execute('lmap'), \"\\n\")), get(b:, 'keymap_name', '-')])",
                        'call feedkeys("i" . %s . "\\<Esc>", \'xt\')' % q(typed), "call add(g:r, getline(1, '$'))",
                        "setglobal kmp=", "enew", "call add(g:r, [&kmp, &g:kmp, len(split(execute('lmap'), \"\\n\")), exists('b:keymap_name')])", "echo g:r"]
            cases.append("\n".join(b))
    # the char of `r`, `f`, `F`, `t` and `T` takes the `:lmap` of the keymap, and the composing chars that follow it (a lam and an alef)
    for name in ["russian-jcuken", "greek_utf-8", "arabic", "dvorak", "hebrew_utf-8"]:
        keys = [k for k in (keys_of(name) or list("abcdefghijklmnopqrstuvwxyz")) if len(k) == 1 and k.isalpha() and k.isascii()] or list("abc")
        for _ in range(12):
            k = rnd.choice(keys)
            cmd = rnd.choice(["r", "r", "2r", "f", "F", "t", "T", "df", "dt", "cfx", "yf", "vf", "vr", "fb;", "f,", "3f"]).replace("fb;", "f" + k + ";").replace("f,", "f" + k + ",")
            text = "".join(rnd.choice(keys + ["x", " ", "\u0644", "\u0627", "\u0438"]) for _ in range(rnd.randint(6, 16)))
            b = DUMP + ["let g:r = []", "set nonu", "set kmp=" + name, "call setline(1, [%s])" % q(text), "normal! 0",
                        'call feedkeys("%s%s%s\\<Esc>", \'xt\')' % (rnd.choice(["", "l", "3l", "$"]), cmd, "" if cmd.endswith((";", ",")) else k),
                        "call add(g:r, [getline(1, '$'), col('.'), [getcharsearch().char, getcharsearch().forward, getcharsearch().until], @\"])", "echo g:r"]
            cases.append("\n".join(b))
    for ar in ["arab", "noarab"]:
        cases.append("\n".join(DUMP + ["set nonu noru nosc", "let g:r = []", "call setline(1, ['abc def', 'xyz'])", "set " + ar, "call add(g:r, [&arab, &rl, &arshape, &deco, &kmp, &iminsert, &imsearch])",
                                       "set noarab", "call add(g:r, [&arab, &rl, &arshape, &deco, &kmp, &iminsert, &imsearch])", "set tbidi", "set arab", "call add(g:r, [&arab, &rl, &arshape, &deco, &kmp, &iminsert, &imsearch])",
                                       "set notbidi noarab", "set arab", "call add(g:r, [&arab, &rl, &arshape, &deco, &kmp])", "echo g:r"]))
    print('\n"---\n'.join(cases))


if __name__ == "__main__":
    main()
