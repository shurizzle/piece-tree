#!/usr/bin/env python3
"""Writes the cases of the corpus `cindent` to stdout from Neovim's test/old/testdir/test_cindent.vim.

Usage: python3 -I tools/cindent_cases.py [test_cindent.vim] > crates/rim/src/editor/script/cases/cindent.vim
Record them with tools/vimscript_oracle.py.
"""
import os, re, sys

path = sys.argv[1] if len(sys.argv) > 1 else os.path.expanduser("~/src/neovim/test/old/testdir/test_cindent.vim")
lines = open(path, encoding="utf-8").read().splitlines()

HELP = """function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction"""

def q(s):
    return "'" + s.replace("'", "''") + "'"

def trim_block(block):
    nonempty = [l for l in block if l.strip()]
    if not nonempty:
        return block
    # common leading whitespace
    pref = None
    for l in nonempty:
        ws = l[:len(l) - len(l.lstrip(" \t"))]
        if pref is None:
            pref = ws
        else:
            i = 0
            while i < len(pref) and i < len(ws) and pref[i] == ws[i]:
                i += 1
            pref = pref[:i]
    n = len(pref or "")
    return [l[n:] if len(l) >= n else "" for l in block]

SET_RE = re.compile(r"^\s*set[l ]+\s*(.*)$")
GOOD_OPTS = ("cino", "cin", "sw", "ts", "exp", "noet", "et", "comments", "cinwords", "cinscope", "inde", "indk", "fo", "tw", "ai", "noai", "si", "nos")

cases = []
i = 0
while i < len(lines):
    m = re.match(r"^\s*func(?:tion)?!? (\w+)\(", lines[i])
    if not m:
        i += 1
        continue
    name = m.group(1)
    start = i + 1
    j = start
    while j < len(lines) and not re.match(r"^\s*endf", lines[j]):
        j += 1
    body = lines[start:j]
    # first code heredoc
    k = 0
    opts = []
    code = None
    while k < len(body):
        l = body[k]
        sm = SET_RE.match(l)
        if sm and any(o in sm.group(1) for o in GOOD_OPTS):
            v = sm.group(1).strip()
            v = " ".join(w for w in v.split() if w not in ("noai", "ai"))
            if v and "&" not in v and "function" not in v:
                opts.append("set " + v)
        hm = re.search(r"let (\w+) =<<\s*(?:trim\s*)?\[(\w+)\]", l)
        if hm and code is None and hm.group(1) == "code":
            tag = hm.group(2)
            k += 1
            block = []
            while k < len(body) and body[k].strip() != "[" + tag + "]":
                block.append(body[k])
                k += 1
            if "trim" in l:
                block = trim_block(block)
            code = block
            break
        k += 1
    if code is not None and len(code) <= 80:
        script = [HELP] + ["set cindent et ts=4 sw=4"] + opts
        script.append("call setline(1, [" + ", ".join(q(x) for x in code) + "])")
        script += ["normal! gg=G", "echo St()"]
        cases.append("\n".join(script))
    i = j + 1

print("\n\"---\n".join(cases))
