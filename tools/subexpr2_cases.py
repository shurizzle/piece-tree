#!/usr/bin/env python3
"""Writes the corpus `subexpr2`: `:s` whose `\\=` expression reads the buffer while the substitution goes on, over ranges, `g`, `n`,
`e` and replacements that break lines, plus some plain replacements.

Usage: python3 -I tools/subexpr2_cases.py [seed] [count] > crates/rim/src/editor/script/cases/subexpr2.vim (seed 1, 400 cases), then
record it with `tools/vimscript_oracle.py`. Patterns and replacements are the ones that mean the same to Vim and to rim's Rust regexes
(no `\\|`, no `&`).
"""
import random
import sys

rng = random.Random(int(sys.argv[1]) if len(sys.argv) > 1 else 1)
WORDS = ['ab', 'xax', 'a', '', 'bab', 'aa b', 'ba', 'éa', 'b']
PATS = ['a', 'b', 'a\\n', '\\n', 'b\\nb', '$', '^', '[ab]\\n', '\\nb', 'x\\na', 'a*\\nb', 'b$', 'a.']
READS = [
    "line('.') . ':' . col('.')",
    "getline('.')",
    "getline(line('.') - 1)",
    "getline(line('.') + 1)",
    "line('$')",
    "string(getline(1, '$'))",
    "submatch(0)",
]
BREAKS = ['', '', "\"\\r\"", "\"\\n\"", "\"Z\\rW\"", "['p', 'q']"]
out = []
for _ in range(int(sys.argv[2]) if len(sys.argv) > 2 else 400):
    lines = [rng.choice(WORDS) for _ in range(rng.randint(1, 5))]
    pat = rng.choice(PATS)
    flags = rng.choice(['', 'g', 'g', 'n', 'gn', 'e', 'ge'])
    n = len(lines)
    rng_ = rng.choice(['%', '%', '', f'{rng.randint(1, n)},$', f'1,{rng.randint(1, n)}'])
    reads = ' . "|" . '.join(rng.sample(READS, rng.randint(1, 3)))
    brk = rng.choice(BREAKS)
    if brk.startswith('['):
        expr = f"add(g:log, {reads}) == [] ? {brk} : {brk}"
    elif brk:
        expr = f"add(g:log, {reads})[-1] . {brk}"
    else:
        expr = f"add(g:log, {reads})[-1]"
    # A plain replacement now and then: the range and the `n` flag search the same way.
    rep = rng.choice(['X', 'X\\rY', '']) if rng.random() < 0.25 else f"\\={expr}"
    out.append("\n".join([
        "set report=0",
        f"call setline(1, {lines!r})".replace("'", "'"),
        "let g:log = []",
        f"call cursor({rng.randint(1, len(lines))}, 1)",
        "let v:errmsg = ''",
        f"silent! {rng_}s/{pat}/{rep}/{flags}",
        "echo string(g:log)",
        "echo string(getline(1, '$')) line('.') col('.') v:errmsg",
    ]))
print('\n"---\n'.join(out))
