#!/usr/bin/env python3
"""Writes the corpus of mouse keys given by commands (`feedkeys()`, `:normal`, the rhs of a mapping): they act at the last place
of the mouse (`mouse_row`, `mouse_col`, set by `nvim_input_mouse()`, the top left cell of grid 0 before it), as `do_mouse` and
`nv_mousescroll` read it. Not here yet: the middle button (rim's message of a clipboard read), Ctrl-click (0.13's
multicursor), `X1Mouse`/`X2Mouse` and a mouse key after an operator. Each case checks the mode, the cursor, the Visual area, the windows, the scroll and `getmousepos()`.

    python3 -I tools/mousekeys_cases.py > crates/rim/src/editor/script/cases/mousekeys.vim

Record it with `tools/vimscript_oracle.py`.
"""

TEXT = 'call setline(1, map(range(1, 60), "\\"line \\" . v:val . \\" alpha beta gamma \\" . repeat(\\"z\\", v:val % 50)"))'
SETUPS = {
    'one': [TEXT],
    'split': [TEXT, 'split'],
    'vsplit': [TEXT, 'vsplit'],
    'nowrap': [TEXT, 'set nowrap', 'normal! 20zl'],
    'number': [TEXT, 'set number', 'split', 'wincmd j'],
}
ECHO = ('echo mode() line(".") col(".") getpos("v")[1:2] winnr() line("w0") winsaveview().leftcol winheight(0) '
        'winwidth(0) getmousepos() v:mouse_win v:mouse_lnum v:mouse_col')


def at(r, c, action='press', button='left'):
    return f"call nvim_input_mouse('{button}', '{action}', '', 0, {r}, {c})"


def fk(keys, mode='x'):
    return f'call feedkeys("{keys}", "{mode}")'


STEPS = {
    'press': [at(5, 10), fk('\\<LeftMouse>')],
    'normal': [at(7, 3), 'execute "normal! \\<LeftMouse>"'],
    'noplace': [fk('\\<LeftMouse>')],
    'noplace_wheel': [fk('\\<ScrollWheelDown>')],
    'release': [at(4, 8), fk('\\<LeftMouse>\\<LeftRelease>')],
    'drag': [at(2, 4), fk('\\<LeftMouse>'), at(9, 12, 'drag'), fk('\\<LeftDrag>')],
    'drag_release': [at(2, 4), fk('\\<LeftMouse>'), at(6, 1, 'drag'), fk('\\<LeftDrag>\\<LeftRelease>')],
    'drag_same': [at(3, 6), fk('\\<LeftMouse>\\<LeftDrag>')],
    'double': [at(3, 14), fk('\\<2-LeftMouse>')],
    'triple': [at(3, 14), fk('\\<3-LeftMouse>')],
    'quad': [at(3, 14), fk('\\<4-LeftMouse>')],
    'extend': ['set mousemodel=extend', at(2, 2), fk('\\<LeftMouse>'), at(8, 9), fk('\\<RightMouse>')],
    'shift_extend': [at(2, 2), fk('v'), at(5, 7), fk('\\<S-LeftMouse>')],
    'star': ['set mousemodel=extend', at(4, 14), fk('\\<S-LeftMouse>')],
    'hash': ['set mousemodel=extend', at(9, 14), fk('\\<S-RightMouse>')],
    'wheel': [at(15, 10), fk('\\<ScrollWheelDown>')],
    'wheel_up': ['normal! 30Gzt', at(1, 1), fk('\\<ScrollWheelUp>')],
    'wheel_right': ['set nowrap', at(3, 3), fk('\\<ScrollWheelRight>')],
    'wheel_fast': [at(3, 3), fk('\\<S-ScrollWheelDown>')],
    'wheel_normal': [at(14, 2), 'execute "normal! \\<ScrollWheelDown>\\<ScrollWheelDown>"'],
    'insert': [at(5, 6), fk('i\\<LeftMouse>X\\<Esc>'), 'echo getline(1, 8)'],
    'insert_wheel': [at(2, 0), fk('A\\<ScrollWheelDown>Y\\<Esc>')],
    'visual_click': [fk('vj'), at(8, 2), fk('\\<LeftMouse>')],
    'map': ['nnoremap <F2> <LeftMouse>', at(6, 9), fk('\\<F2>', 'xt')],
    'map_remap': ['nmap Q <LeftMouse>', at(10, 0), fk('Q', 'xt')],
    'map_wheel': ['nnoremap Q <ScrollWheelDown>', at(13, 20), fk('Q', 'xt')],
    'map_drag': ['nnoremap Q <LeftMouse>', 'nnoremap W <LeftDrag>', at(1, 1), fk('Q', 'xt'), at(5, 5, 'drag'),
                 fk('W', 'xt')],
    'status': [at(11, 5), fk('\\<LeftMouse>'), at(7, 5, 'drag'), fk('\\<LeftDrag>\\<LeftRelease>')],
    'cmdline_row': [at(23, 5), fk('\\<LeftMouse>')],
    'count': [at(4, 4), fk('3\\<LeftMouse>')],
}

cases = []
for setup, lines in SETUPS.items():
    for name, steps in STEPS.items():
        cases.append('\n'.join(lines + ['redraw'] + steps + [ECHO]))
print('\n"---\n'.join(cases))
