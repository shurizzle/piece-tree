#!/usr/bin/env python3
"""Writes the corpus of `Ctrl+A` and `Ctrl+X` (`op_addsub`, `do_addsub` of `ops.c`): 'nrformats' (`bin`, `octal`, `hex`,
`alpha`, `unsigned`, `blank`), negative numbers, wraparound, leading zeros, the case of hex digits, Normal mode and the three Visual
modes, `g Ctrl+A`, counts, the cursor, `'[`/`']`/`'.` and the message.

    python3 -I tools/addsub_cases.py > crates/rim/src/editor/script/cases/addsub.vim

Record it with `tools/vimscript_oracle.py`.
"""

LINES = [
    'x 7 y', '-3', 'a-3', 'x -0x0f', '0x0F', '0xff', '0b1011', '0B0', '007', '0o17', '0789', '9223372036854775807',
    '18446744073709551615', '-9223372036854775808', 'word', 'zZ', '1-2', 'a1b2c3', 'é 5', '  12  -7 0x1a',
]
NF = ['', 'bin,hex', 'octal', 'hex', 'bin', 'alpha', 'unsigned', 'blank', 'octal,hex,bin,alpha']
NORMAL = ['\\<C-A>', '\\<C-X>', '5\\<C-A>', '12\\<C-X>', '$\\<C-A>', 'w\\<C-A>', '0\\<C-X>']
ECHO = ['echo getline(1, "$")', 'echo getcurpos() getpos("\'[") getpos("\']") getpos("\'.")']


def case(setup, keys):
    return '\n'.join(setup + [f'execute "normal! {keys}"'] + ECHO)


cases = []
for nf in NF:
    for line in LINES:
        for keys in NORMAL:
            cases.append(case([f'set nrformats={nf}', f'call setline(1, {line!r})'.replace("'", '"')], keys))

BLOCK = ['x 1 y 2', 'a 9 -1', '-5 b 0x0f', 'q', '3 4 5', 'é8 -0b11', '07 0x7 -2']
VISUAL = [
    'VG\\<C-A>', 'VGg\\<C-A>', 'VG3\\<C-X>', 'VG3g\\<C-X>', 'vjj\\<C-A>', 'lvjjl\\<C-X>', 'v$\\<C-A>', 'jlvj$\\<C-A>',
    '\\<C-V>jjl\\<C-A>', '\\<C-V>Gllg\\<C-A>', '\\<C-V>G$\\<C-A>', 'll\\<C-V>Gl\\<C-X>', 'vl\\<C-A>', 'jvjj2g\\<C-X>',
    'jvj\\<C-A>', 'Vjj\\<C-A>u',
]
for nf in ['bin,hex', 'octal,alpha', 'unsigned', 'blank', '']:
    for keys in VISUAL:
        cases.append(case([f'set nrformats={nf}', 'set report=0', f'call setline(1, {BLOCK!r})'.replace("'", '"')], keys))
for keys in ['vjj\\<C-A>', '\\<C-V>jj$\\<C-A>', 'Vj\\<C-X>']:
    cases.append(case(['set selection=exclusive', f'call setline(1, {BLOCK!r})'.replace("'", '"')], keys))
    cases.append(case(['set virtualedit=all', f'call setline(1, {BLOCK!r})'.replace("'", '"')], '$5l' + keys))
cases.append(case(['call setline(1, ["0xAB", "0xcd"])'], '\\<C-A>j\\<C-A>k\\<C-A>'))
cases.append(case(['call setline(1, ["1", "2"])'], '\\<C-A>j.'))
print('\n"---\n'.join(cases))
