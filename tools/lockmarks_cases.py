#!/usr/bin/env python3
"""Writes the corpus of `:lockmarks` (`CMOD_LOCKMARKS`): the commands that leave `'[`/`']` alone under it (shift, delete, `r` of
Visual mode, case operators, join, Ctrl-A, yank, `=`, `gq`/`gw`, `:move`, `:copy`, `:append`, `:s`, `:read`), the ones that put the
old marks back (put, `g@`, filters, writes), the marks that do not follow lines (`mark_adjust`, `mark_col_adjust`) and the places
that still set the marks (undo, Insert mode, `m[`). Each command also runs without the modifier.

    python3 -I tools/lockmarks_cases.py > crates/rim/src/editor/script/cases/lockmarks.vim

Record it with `tools/vimscript_oracle.py`.
"""

TEXT = 'call setline(1, ["one two 7", "  three four 8", "five six", "seven 9 eight", "nine ten", "eleven twelve"])'
# Known marks: `'[`/`']`, named and file marks, `'<`/`'>`, the jump and change lists.
SETUP = [
    TEXT,
    'call setreg(\'"\', ["r1", "r2"])',
    'call setpos("\'[", [0, 5, 2, 0])',
    'call setpos("\']", [0, 6, 3, 0])',
    'call setpos("\'a", [0, 4, 3, 0])',
    'call setpos("\'b", [0, 2, 5, 0])',
    'call setpos("\'A", [0, 5, 1, 0])',
    'call setpos("\'<", [0, 3, 1, 0])',
    'call setpos("\'>", [0, 4, 2, 0])',
    'normal! 2G',
]
ECHO = [
    'echo getline(1, "$")',
    'echo getpos("\'[") getpos("\']") getcurpos()',
    'echo getpos("\'a") getpos("\'b") getpos("\'A") getpos("\'<") getpos("\'>") getpos("\'\'")',
    'echo getpos("\'.") getpos("\'^") len(getchangelist()[0])',
]
CMDS = [
    '2,3>', '3<', 'normal! >j', 'normal! 2>>',
    '2,3d', '5d', 'normal! dw', 'normal! d2j', 'normal! vjd', 'normal! 3Gdd', 'normal! x',
    'normal! vjrx', 'normal! rx', 'normal! 3rx',
    'normal! g~w', 'normal! ~', 'normal! vjU', 'normal! gUU',
    '2,3j', '1,4j!', 'normal! J', 'normal! gJ', 'normal! 3J', 'normal! 4Gk$J',
    'normal! 1G5\\<C-A>', 'normal! 1GVG\\<C-A>', 'normal! 4G\\<C-X>',
    '2,3y', 'normal! yw', 'normal! yj', 'normal! vjy',
    'normal! =j', 'normal! ==',
    'set tw=8 | normal! gqj', 'set tw=8 | normal! gwj', 'set tw=8 | normal! 1Ggqq',
    '2m4', '4m1', '2,3m$', '5m0', '2t4', '1,2t$', '3t0',
    '2,3s/e/E/g', 's/^/x/', '%s/o/0/', '2,3s/e/\\r/',
    'normal! p', 'normal! P', '2put', '0put', 'normal! 3Gyyjp',
    '2,3!sort', '2,3!tr a-z A-Z', '2!echo x; echo y',
    'g/e/d', 'v/o/s/^/-/',
    'call append(1, "new")', 'call deletebufline("", 2)', 'call setline(2, "same")',
    'normal! onew\\<Esc>', 'normal! Onew\\<Esc>', 'normal! itext\\<Esc>', 'normal! cwX\\<Esc>', 'normal! ccX\\<Esc>',
    'normal! \\<C-V>jIxx\\<Esc>', 'normal! \\<C-V>jAyy\\<Esc>', 'normal! \\<C-V>jcz\\<Esc>',
    'normal! m[', 'normal! 4Gm]',
    'delmarks a', 'normal! ddu', 'normal! dd', 'undo',
]


def run(cmd, lock):
    pre = 'lockmarks ' if lock else ''
    if cmd.startswith('set ') and ' | ' in cmd:
        s, c = cmd.split(' | ', 1)
        return [s, f'execute "{pre}{c}"']
    if cmd.startswith('normal! '):
        return [f'execute "{pre}{cmd}"']
    return [pre + cmd]


cases = []
for cmd in CMDS:
    for lock in (True, False):
        cases.append('\n'.join(SETUP + run(cmd, lock) + ECHO))

READ = ['call writefile(["r1", "r2"], "Xlm")']
SPECIAL = [
    # `:read`, `:write` of a range, `:write` of the buffer (restore the marks it sets).
    READ + SETUP + ['lockmarks 2read Xlm'] + ECHO,
    READ + SETUP + ['2read Xlm'] + ECHO,
    READ + SETUP + ['lockmarks 0read Xlm'] + ECHO,
    SETUP + ['lockmarks 2,3write Xw'] + ECHO + ['echo readfile("Xw")'],
    SETUP + ['2,3write Xw'] + ECHO,
    SETUP + ['lockmarks write Xw2'] + ECHO,
    SETUP + ['write Xw2'] + ECHO,
    SETUP + ['lockmarks 2,3write !cat'] + ECHO,
    # `:append`, `:insert`, `:change`.
    SETUP + ['lockmarks 2append', 'a1', 'a2', '.'] + ECHO,
    SETUP + ['2append', 'a1', 'a2', '.'] + ECHO,
    SETUP + ['lockmarks 3insert', 'i1', '.'] + ECHO,
    SETUP + ['lockmarks 2,3change', 'c1', '.'] + ECHO,
    # 'operatorfunc': the function sees the marks of the area, they are put back after it.
    SETUP + ['function! Op(t)', '  echo "in" a:t getpos("\'[") getpos("\']")', '  normal! x', 'endfunction', 'set opfunc=Op',
             'lockmarks normal! g@j'] + ECHO,
    SETUP + ['function! Op(t)', '  echo "in" a:t getpos("\'[") getpos("\']")', '  normal! x', 'endfunction', 'set opfunc=Op',
             'normal! g@j'] + ECHO,
    SETUP + ['function! Op(t)', '  echo "in" a:t getpos("\'[") getpos("\']")', '  normal! x', 'endfunction', 'set opfunc=Op',
             'lockmarks normal! g@iw'] + ECHO,
    # A filter sees the marks move: the folds of the lines it replaces.
    SETUP + ['2,3fold', 'lockmarks 1,4!sort', 'echo foldclosed(2) foldclosed(3)'] + ECHO,
    # A put with autocommands sees the new marks.
    SETUP + ['autocmd TextPutPost * echo "put" getpos("\'[") getpos("\']")', 'lockmarks normal! p'] + ECHO,
    SETUP + ['autocmd TextYankPost * echo "yank" getpos("\'[") getpos("\']")', 'lockmarks normal! yj'] + ECHO,
    # In a function, in `:execute`, in `:normal` without `!`, in a user command, nested.
    SETUP + ['function! F()', '  2,3d', 'endfunction', 'lockmarks call F()'] + ECHO,
    SETUP + ['lockmarks execute "2,3d"'] + ECHO,
    SETUP + ['nnoremap Q dd', 'lockmarks normal Q'] + ECHO,
    SETUP + ['command! D 2,3d', 'lockmarks D'] + ECHO,
    SETUP + ['lockmarks silent 2,3d'] + ECHO,
    SETUP + ['silent lockmarks keepjumps 2,3d'] + ECHO,
    SETUP + ['lockmarks 2,3d | 1d'] + ECHO,
    # The jump list and the tag stack.
    SETUP + ['normal! 1G5G6G', 'lockmarks 2,3d', 'echo map(getjumplist()[0], "v:val.lnum")'] + ECHO,
    SETUP + ['normal! 1G5G6G', '2,3d', 'echo map(getjumplist()[0], "v:val.lnum")'] + ECHO,
    # The cursor of another window.
    SETUP + ['split', 'normal! 5G', 'wincmd w', 'lockmarks 2,3d', 'wincmd w', 'echo line(".")'] + ECHO,
    # A join with a mark on the joined line (`mark_col_adjust`).
    SETUP + ['call setpos("\'c", [0, 3, 6, 0])', 'lockmarks 2j', 'echo getpos("\'c")'] + ECHO,
    SETUP + ['call setpos("\'c", [0, 3, 6, 0])', '2j', 'echo getpos("\'c")'] + ECHO,
    # Insert with marks after the cursor on its line (`mark_col_adjust` of a split line).
    SETUP + ['call setpos("\'c", [0, 2, 10, 0])', 'execute "lockmarks normal! 2G4|i\\<CR>\\<Esc>"', 'echo getpos("\'c")'] + ECHO,
    SETUP + ['call setpos("\'c", [0, 2, 10, 0])', 'execute "normal! 2G4|i\\<CR>\\<Esc>"', 'echo getpos("\'c")'] + ECHO,
    # The quickfix list.
    SETUP + ['call setqflist([{"bufnr": bufnr(), "lnum": 5}])', 'lockmarks 2,3d', 'echo getqflist()[0].lnum'] + ECHO,
    SETUP + ['call setqflist([{"bufnr": bufnr(), "lnum": 5}])', '2,3d', 'echo getqflist()[0].lnum'] + ECHO,
    # Undo and redo under the modifier.
    SETUP + ['2,3d', 'lockmarks undo'] + ECHO,
    SETUP + ['2,3d', 'undo', 'lockmarks redo'] + ECHO,
    # Diff mode with an external diff writes its files under the modifier.
    SETUP + ['set diffopt-=internal', 'diffthis', 'vnew', 'call setline(1, ["one", "x"])', 'diffthis', 'wincmd w'] + ECHO,
    # `:keepjumps` (`CMOD_KEEPJUMPS`): no `setpcmark`, `'.`, `'^` and the change list stay.
    SETUP + ['keepjumps 2,3d'] + ECHO,
    SETUP + ['keepjumps normal! 5G'] + ECHO,
    SETUP + ['execute "keepjumps normal! 3Gixy\\<Esc>"'] + ECHO,
    SETUP + ['keepjumps call setline(4, "new")', 'keepjumps s/e/E/'] + ECHO,
    SETUP + ['keepjumps normal! 1G\x01'] + ECHO,
    # `''` of the window after `:edit`, Ctrl-^ and `:split file` (`do_ecmd`).
    SETUP + ['call writefile(["x1", "x2", "x3"], "Xalt")', 'normal! 5G3G', 'edit Xalt', 'echo getpos("\'\'") line(".")',
             'normal! 3G1G', 'execute "normal! \\<C-^>"', 'echo getpos("\'\'") line(".")'],
    SETUP + ['call writefile(["x1", "x2", "x3"], "Xalt")', 'normal! 5G3G', 'split Xalt', 'echo getpos("\'\'") line(".")',
             'normal! 3G', 'wincmd p', 'echo getpos("\'\'") line(".")'],
    SETUP + ['normal! 5G3G', 'enew', 'echo getpos("\'\'")', 'execute "normal! \\<C-^>"', 'echo getpos("\'\'") line(".")'],
]
for c in SPECIAL:
    cases.append('\n'.join(c))
print('\n"---\n'.join(cases))
