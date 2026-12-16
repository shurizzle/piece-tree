#!/usr/bin/env python3
"""Writes the corpus `subexpr2`: `:s` whose `\\=` expression reads the buffer while the substitution goes on, over ranges, `g`, `n`,
`e` and replacements that break lines, plus some plain replacements; then expressions that fail at some match (an undefined
variable, a value that is no string), with `silent!`, plain, in `:try` and in a function with `abort`.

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
# Expressions that fail at the match the counter says: the replacement is empty, and the error may end the command (`aborting()`).
# A function called after the error makes `aborting()` true at once (`update_force_abort`): the match itself is not substituted.
FAILS = ["nosuch", "{'a': 1}", "function('tr')", "[1, [2]]", "1 +", "nosuch . toupper('x')", "[{}][0] . line('.')"]
WRAPS = [
    lambda c: [f"silent! {c}"],
    lambda c: [c],
    lambda c: [f"try | {c} | catch | let g:log += ['caught ' . v:exception] | endtry"],
    lambda c: ["function! Run() abort", f"  {c}", "  let g:log += ['after']", "endfunction", "silent! call Run()"],
    lambda c: ["function! Run()", f"  {c}", "  let g:log += ['after']", "endfunction", "call Run()"],
]
for _ in range(int(sys.argv[3]) if len(sys.argv) > 3 else 120):
    lines = [rng.choice(WORDS) for _ in range(rng.randint(1, 5))]
    pat = rng.choice(PATS)
    flags = rng.choice(['', 'g', 'g', 'e', 'ge', 'gn'])
    at = rng.randint(1, 3)
    brk = rng.choice(['', '', "\"\\r\"", "\"Z\\rW\""])
    ok = f"'Y' . {brk}" if brk else "'Y'"
    expr = f"len(add(g:log, line('.') . ':' . col('.'))) == {at} ? {rng.choice(FAILS)} : {ok}"
    rg = rng.choice(['%', '%', ''])
    cur = rng.randint(1, len(lines))
    wrap = rng.randrange(len(WRAPS))
    # Neovim never ends there: an error that aborts (`:try`, `abort`) at a match that takes a line break, with `g`, leaves `matchcol`
    # at the start of the next line and the same match is found again and again.
    if wrap in (2, 3) and '\\n' in pat:
        flags = flags.replace('g', '')
    cmd = f"{rg}s/{pat}/\\={expr}/{flags}"
    out.append("\n".join([
        "set report=0",
        f"call setline(1, {lines!r})",
        "let g:log = []",
        f"call cursor({cur}, 1)",
        "let v:errmsg = ''",
        *WRAPS[wrap](cmd),
        "echo string(g:log)",
        "echo string(getline(1, '$')) line('.') col('.') v:errmsg",
    ]))
print('\n"---\n'.join(out))
