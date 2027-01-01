#!/usr/bin/env python3
"""Writes the corpus of mouse keys given by commands (`feedkeys()`, `:normal`, the rhs of a mapping): they act at the last place
of the mouse (`mouse_row`, `mouse_col`, set by `nvim_input_mouse()`, the top left cell of grid 0 before it), as `do_mouse` and
`nv_mousescroll` read it. Not here yet: the middle button (rim's message of a clipboard read), Ctrl-click (0.13's
multicursor), `X1Mouse`/`X2Mouse` and a mouse key after an operator. Each case checks the mode, the cursor, the Visual area, the windows, the scroll and `getmousepos()`.

    python3 -I tools/mousekeys_cases.py > crates/rim/src/editor/script/cases/mousekeys.vim
    python3 -I tools/mousekeys_cases.py input > crates/rim/src/editor/script/cases/mousekeys2.vim

`input` is the batch of mouse keys read as input: recorded by `q` and replayed by `@`, got by `getchar()`/`getcharstr()`
(`v:mouse_win`, `v:mouse_winid`, `v:mouse_lnum`, `v:mouse_col`) and queued by `nvim_input()` (`input_enqueue`).

Record it with `tools/vimscript_oracle.py`.
"""

import sys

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

GET = 'echo keytrans(g:c) getcharmod() v:mouse_win v:mouse_winid v:mouse_lnum v:mouse_col'
REG = 'echo keytrans(getreg("a")) strtrans(getreg("a")) reg_recorded() getregtype("a")'
INPUT = {
    'rec_click': [at(5, 10), fk('qa\\<LeftMouse>q', 'xt'), REG],
    'rec_click_x': [at(5, 10), fk('qa\\<LeftMouse>q'), REG],
    'rec_double': [at(3, 14), fk('qa\\<2-LeftMouse>q', 'xt'), REG],
    'rec_wheel': [at(15, 10), fk('qa\\<ScrollWheelDown>\\<S-ScrollWheelUp>q', 'xt'), REG],
    'rec_drag': [at(2, 4), fk('qa\\<LeftMouse>', 'xt'), at(9, 12, 'drag'), fk('\\<LeftDrag>\\<LeftRelease>q', 'xt'), REG],
    'rec_insert': [at(5, 6), fk('qai\\<LeftMouse>X\\<Esc>q', 'xt'), REG, 'echo getline(1, 6)'],
    'rec_replay': [at(5, 10), fk('qa\\<LeftMouse>q', 'xt'), 'normal! gg', at(9, 3), fk('@a', 'xt'), REG],
    'rec_replay_wheel': [at(15, 10), fk('qa\\<ScrollWheelDown>q', 'xt'), 'normal! gg', fk('@a', 'xt')],
    'rec_map': ['nnoremap Q <LeftMouse>', at(6, 9), fk('qaQq', 'xt'), REG],
    'rec_setreg': ['let @a = "\\<LeftMouse>"', at(8, 2), fk('@a', 'xt'), REG],
    'get_click': [at(5, 10), 'call feedkeys("\\<LeftMouse>")', 'let g:c = getchar()', GET],
    'get_str': [at(5, 10), 'call feedkeys("\\<LeftMouse>")', 'let g:c = getcharstr()', GET],
    'get_zero': [at(9, 3), 'call feedkeys("\\<RightMouse>")', 'let g:c = getchar(0)', GET],
    'get_peek': [at(9, 3), 'call feedkeys("\\<LeftMouse>")', 'echo getchar(1) v:mouse_win', 'let g:c = getchar()', GET],
    'get_double': [at(3, 14), 'call feedkeys("\\<2-LeftMouse>")', 'let g:c = getchar()', GET],
    'get_mods': [at(4, 7), 'call feedkeys("\\<C-S-LeftMouse>")', 'let g:c = getchar()', GET],
    'get_wheel': [at(12, 20), 'call feedkeys("\\<ScrollWheelUp>")', 'let g:c = getchar()', GET],
    'get_noplace': ['call feedkeys("\\<LeftMouse>")', 'let g:c = getchar()', GET],
    'get_past_end': [at(2, 70), 'call feedkeys("\\<LeftRelease>")', 'let g:c = getchar()', GET],
    'get_status': [at(11, 5), 'call feedkeys("\\<LeftMouse>")', 'let g:c = getchar()', GET],
    'get_cmdline': [at(23, 5), 'call feedkeys("\\<LeftMouse>")', 'let g:c = getchar()', GET],
    'get_move': [at(4, 4), 'call feedkeys("\\<MouseMove>a")', 'let g:c = getchar()', GET],
    'get_reset': [at(5, 10), 'call feedkeys("\\<LeftMouse>b")', 'let g:c = getchar()', 'let g:c = getchar()', GET],
    'get_queued': [at(6, 8), 'let g:c = getchar(0)', GET, 'let g:c = getchar(0)', GET],
    'get_queued_release': [at(6, 8, 'release'), 'let g:c = getchar()', GET],
    'get_queued_wheel': [at(6, 8, 'down', 'wheel'), 'let g:c = getchar()', GET],
    'input': ['echo nvim_input("ab<Left>")', 'let g:c = getchar()', GET, 'let g:c = getchar()', GET,
              'let g:c = getchar()', GET],
    'input_mouse': ['echo nvim_input("<LeftMouse>")', 'let g:c = getchar()', GET],
    'input_place': ['echo nvim_input("<LeftMouse><12,4>")', 'echo getmousepos()', 'let g:c = getchar()', GET],
    'input_place_clamp': ['echo nvim_input("<RightMouse><500,300>")', 'echo getmousepos()', 'let g:c = getchar()', GET],
    'input_multi': ['echo nvim_input("<LeftMouse><3,3><LeftMouse><3,3><LeftMouse><3,3>")', 'let g:c = getchar()', GET,
                    'let g:c = getchar()', GET, 'let g:c = getchar()', GET],
    'input_drag_same': ['echo nvim_input("<LeftMouse><3,3><LeftDrag><3,3>x")', 'let g:c = getchar()', GET,
                        'let g:c = getchar()', GET],
    'input_invalid': ['echo nvim_input("<Foo>x<lt>")', 'let g:c = getchar()', GET, 'let g:c = getchar()', GET],
    'input_incomplete': ['echo nvim_input("y<Lef")', 'let g:c = getchar()', GET, 'echo getchar(0)'],
    'input_mods': ['echo nvim_input("<C-x><M-a><S-F3>")', 'let g:c = getchar()', GET, 'let g:c = getchar()', GET,
                   'let g:c = getchar()', GET],
    'input_args': ['echo nvim_input(3)', 'echo nvim_input("")', 'echo nvim_input([])'],
    # `got_int` would end the script and the oracle's `-c` commands after it: the interrupt is caught.
    'input_ctrl_c': ['try', 'echo nvim_input("ab<C-c>x")', 'echo "after"', 'catch', 'echo v:exception', 'endtry',
                     'echo getchar(0)', 'let g:c = getchar(0)', GET],
    'input_ctrl_c_raw': ['try', 'echo nvim_input("ab\\<C-c>x<C-S-c>")', 'catch', 'echo v:exception', 'endtry',
                         'echo getchar(0)', 'let g:c = getchar(0)', GET, 'let g:c = getchar(0)', GET],
}

cases = []
if sys.argv[1:] == ['input']:
    for setup in ('one', 'split'):
        for name, steps in INPUT.items():
            cases.append('\n'.join(SETUPS[setup] + ['redraw'] + steps + [ECHO]))
else:
    for setup, lines in SETUPS.items():
        for name, steps in STEPS.items():
            cases.append('\n'.join(lines + ['redraw'] + steps + [ECHO]))
print('\n"---\n'.join(cases))
