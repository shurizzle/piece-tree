#!/usr/bin/env python3
"""Writes the corpus of 'scrolloffpad' (`use_scrolloffpad`, `scrolloffpad_eof_pressure` of move.c): the cursor kept in the middle
at the end of the buffer, global and local values, with 'scrolloff', short and wrapped lines, split windows, folds.

    python3 -I tools/scrolloffpad_cases.py > crates/rim/src/editor/script/cases/scrolloffpad.vim

Record it with `tools/vimscript_oracle.py`.
"""
import itertools

ECHO = 'echo line("w0") line("w$") winline() line(".") &l:so &l:sop'
TEXTS = {
    'short': 'call setline(1, map(range(1, 60), "\\"l\\" . v:val"))',
    'wrapped': 'call setline(1, map(range(1, 60), "repeat(\\"w\\", (v:val * 37) % 200 + 1)"))',
}
SETS = [
    'set so=3 sop=1',
    'set so=999 sop=1',
    'set so=5 sop=0',
    'set so=0 sop=1',
    'set so=5 | setlocal sop=1',
    'set so=5 sop=1 | setlocal sop=0',
    'set sop=1 | setlocal so=4',
    'set so=4 sop=1 | setlocal sop=-1',
]
WINS = ['', 'sp | resize 9']
KEYS = [
    ['G'],
    ['55G', 'j', 'j', 'j'],
    ['G', 'k', 'k', '10k'],
    ['50G', '\\<C-D>', '\\<C-D>'],
    ['\\<C-F>\\<C-F>\\<C-F>', 'G'],
    ['G', '\\<C-E>', '\\<C-Y>'],
    ['G', 'zb', 'zt', 'zz'],
    ['58Gzz', 'gg'],
]
FOLD = 'set fdm=manual | 40,50fold'

cases = []
for text, sets, win, keys in itertools.product(TEXTS, SETS, WINS, KEYS):
    lines = ['set ts=8 sw=8 noet', TEXTS[text], sets]
    if win:
        lines.append(win)
    lines += ['redraw', ECHO]
    for k in keys:
        lines += [f'execute "normal! {k}"', ECHO]
    cases.append('\n'.join(lines))
for keys in KEYS[:4]:
    lines = ['set ts=8 sw=8 noet', TEXTS['short'], 'set so=5 sop=1', FOLD, 'redraw', ECHO]
    for k in keys:
        lines += [f'execute "normal! {k}"', ECHO]
    cases.append('\n'.join(lines))
# The value itself: E474 below zero, -1 only for the local value, `:setlocal sop?`, `:set sop<`.
cases.append('\n'.join([
    'set sop=-1', 'echo &sop &g:sop &l:sop', 'setlocal sop=-2', 'setlocal sop=2', 'echo &sop &g:sop &l:sop', 'setlocal sop?', 'set sop?',
    'setlocal sop<', 'echo &sop &g:sop &l:sop', 'setlocal sop=-1', 'echo &sop &g:sop &l:sop', 'setglobal sop=3', 'split', 'echo &sop &g:sop &l:sop',
]))
print('\n"---\n'.join(cases))
