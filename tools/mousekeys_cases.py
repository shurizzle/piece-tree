#!/usr/bin/env python3
"""Writes the corpus of mouse keys given by commands (`feedkeys()`, `:normal`, the rhs of a mapping): they act at the last place
of the mouse (`mouse_row`, `mouse_col`, set by `nvim_input_mouse()`, the top left cell of grid 0 before it), as `do_mouse` and
`nv_mousescroll` read it. Not here: Ctrl-click (0.13's multicursor). A case with the middle button and no register sets
`g:loaded_clipboard_provider`: Neovim then has no clipboard provider, as rim without a terminal to ask (the middle button in
Select mode puts `"+`, `"+p`, which is then the unnamed register). Each case checks the mode, the cursor, the Visual area, the windows, the scroll and `getmousepos()`.

    python3 -I tools/mousekeys_cases.py > crates/rim/src/editor/script/cases/mousekeys.vim
    python3 -I tools/mousekeys_cases.py input > crates/rim/src/editor/script/cases/mousekeys2.vim
    python3 -I tools/mousekeys_cases.py readers > crates/rim/src/editor/script/cases/mousekeys3.vim
    python3 -I tools/mousekeys_cases.py modes > crates/rim/src/editor/script/cases/mousekeys4.vim

`modes` is the batch of mouse keys in the command line, `input()`, `X1Mouse`/`X2Mouse`, `<MouseMove>` and 'mousemoveevent', a
mouse key as the motion of an operator (multiple clicks included), the middle button in Normal, Visual, Insert and Replace mode
(registers, counts, `.`) and Select mode clicks.

`input` is the batch of mouse keys read as input: recorded by `q` and replayed by `@`, got by `getchar()`/`getcharstr()`
(`v:mouse_win`, `v:mouse_winid`, `v:mouse_lnum`, `v:mouse_col`) and queued by `nvim_input()` (`input_enqueue`).

`readers` is the batch of the places that read one more key and get a mouse key: the char of `f`, `t`, `r`, `m`, `'`, `q`, `@`,
`"`, `z`, `CTRL-W`, Insert `CTRL-V`, `CTRL-K`, `CTRL-R`, the command line's `CTRL-V`, `input()`, `inputlist()`, `confirm()`,
`:normal` in a mapping; also `v:useractive` (`input_enqueue`) and the window `:split` closes when the edit fails.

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

GL = 'echo getline(1, 3)->map("strtrans(v:val)")'
READERS = {
    'f': [at(5, 10), fk('f\\<LeftMouse>')],
    'f_count': [at(5, 10), fk('2t\\<LeftMouse>')],
    'r': [at(5, 10), fk('r\\<LeftMouse>'), GL],
    'r_count': [at(5, 10), fk('3r\\<RightMouse>'), GL],
    'm': [at(5, 10), fk('m\\<LeftMouse>'), 'echo getmarklist(bufnr())'],
    'quote': [at(5, 10), fk("'\\<LeftMouse>")],
    'backtick': [at(5, 10), fk('`\\<ScrollWheelDown>')],
    'q': [at(5, 10), fk('q\\<LeftMouse>'), 'echo reg_recording()'],
    'at': [at(5, 10), fk('@\\<LeftMouse>')],
    'regname': [at(5, 10), fk('"\\<LeftMouse>yy'), 'echo getreg(\'"\')'],
    'z': [at(5, 10), fk('z\\<LeftMouse>')],
    'ctrlw': [at(5, 10), fk('\\<C-W>\\<LeftMouse>')],
    'g': [at(5, 10), fk('g\\<RightMouse>')],
    'ins_ctrlv': [at(5, 10), fk('i\\<C-V>\\<LeftMouse>\\<Esc>'), GL],
    'ins_ctrlk': [at(5, 10), fk('i\\<C-K>\\<LeftMouse>\\<Esc>'), GL],
    'ins_ctrlk2': [at(5, 10), fk('i\\<C-K>a\\<LeftMouse>\\<Esc>'), GL],
    'ins_ctrlr': [at(5, 10), fk('i\\<C-R>\\<LeftMouse>\\<Esc>'), GL],
    'ins_ctrlo': [at(5, 10), fk('i\\<C-O>\\<LeftMouse>x\\<Esc>'), GL],
    'cmd_ctrlv': [at(5, 10), fk(':let g:c = "\\<C-V>\\<LeftMouse>"\\<CR>'), 'echo keytrans(g:c) strtrans(g:c)'],
    'input': [at(5, 10), 'call feedkeys("ab\\<LeftMouse>c\\<CR>")', 'let g:c = input("> ")', 'echo keytrans(g:c)'],
    'inputlist': [at(2, 0), 'call feedkeys("\\<LeftMouse>")', 'echo inputlist(["a", "b", "c"])'],
    'inputlist_wheel': ['call feedkeys("\\<ScrollWheelDown>2\\<CR>")', 'echo inputlist(["a", "b", "c"])'],
    'confirm': [at(5, 10), 'call feedkeys("\\<LeftMouse>n")', 'echo confirm("q?", "&Yes\\n&No")'],
    'normal_map': ['nnoremap Q <Cmd>execute "normal! \\<LeftMouse>"<CR>', at(6, 9), fk('Q', 'xt')],
    'useractive': ['echo v:useractive', 'call nvim_input("")', 'echo v:useractive',
                   "call nvim_input_mouse('left', 'press', '', 0, 1, 1)", 'echo v:useractive', 'call nvim_input("x")',
                   'echo v:useractive > 0 type(v:useractive)', 'try', 'let v:useractive = 1', 'catch',
                   'echo v:exception', 'endtry'],
    'split_fail': ['au BufNew * throw "x"', 'try', 'split Xfoo', 'catch', 'echo v:exception', 'endtry', 'au! BufNew',
                   'echo winnr("$") bufname()'],
    'new_fail': ['au BufNew * throw "x"', 'try', 'new Xfoo', 'catch', 'echo v:exception', 'endtry', 'au! BufNew',
                 'echo winnr("$") bufname()'],
}

# Added after the first recording: appended so the recorded cases keep their places.
LATE = ('backtick', 'g', 'ins_ctrlv', 'ins_ctrlk', 'ins_ctrlk2', 'ins_ctrlr', 'ins_ctrlo', 'inputlist', 'normal_map', 'input')
READERS = {k: v for k, v in READERS.items() if k not in LATE} | {k: READERS[k] for k in LATE}

CL = 'echo g:c'
GLM = 'echo getline(1, 8)->map("strtrans(v:val)")'
MODES = {
    'cmd_click': [at(23, 14), fk(":let g:c = 'abcdef'\\<LeftMouse>X\\<CR>"), CL],
    'cmd_click_end': [at(23, 70), fk(":let g:c = 'abc'\\<Left>\\<Left>\\<LeftMouse>X\\<CR>"), CL],
    'cmd_right': [at(23, 14), fk(":let g:c = 'abcdef'\\<RightMouse>X\\<CR>"), CL],
    'cmd_drag_alone': [at(23, 14), fk(":let g:c = 'abcdef'\\<LeftDrag>X\\<CR>"), CL],
    'cmd_release_alone': [at(23, 14), fk(":let g:c = 'abcdef'\\<LeftRelease>X\\<CR>"), CL],
    'cmd_drag': [at(23, 14), fk(":let g:c = 'abcdef'\\<LeftMouse>"), at(23, 16, 'drag'), fk('\\<LeftDrag>X\\<CR>'), CL],
    'cmd_release_drag': [at(23, 14), fk(":let g:c = 'abcdef'\\<LeftMouse>\\<LeftRelease>"), at(23, 16, 'drag'),
                         fk('\\<LeftDrag>X\\<CR>'), CL],
    'cmd_above': [at(3, 14), fk(":let g:c = 'abcdef'\\<LeftMouse>X\\<CR>"), CL],
    'cmd_wheel': [at(23, 14), fk(":let g:c = 'abcdef'\\<ScrollWheelUp>X\\<CR>"), CL],
    'cmd_x1': [at(23, 14), fk(":let g:c = 'abcdef'\\<X1Mouse>\\<X2Mouse>X\\<CR>"), CL],
    'cmd_move': [at(23, 14), fk(":let g:c = 'abcdef'\\<MouseMove>X\\<CR>"), CL],
    'cmd_middle_drag': [at(23, 14), fk(":let g:c = 'abcdef'\\<MiddleDrag>\\<MiddleRelease>X\\<CR>"), CL],
    'search_click': [at(23, 3), fk('/alpha\\<LeftMouse>x\\<CR>')],
    'search_echo': [at(23, 3), fk(":echo 'abc'\\<LeftMouse>\\<CR>"), 'echon "z"'],
    'input_secret': [at(23, 3), 'call feedkeys("abcd\\<LeftMouse>X\\<CR>")', 'let g:c = inputsecret("> ")', CL],
    'input_wide': [at(23, 6), 'call feedkeys("\\u3042\\u3044\\u3046\\<LeftMouse>X\\<CR>")', 'let g:c = input(">")', CL],
    'x1': [at(5, 10), fk('\\<X1Mouse>')],
    'x2': [at(5, 10), fk('\\<X2Mouse>')],
    'x1_drag': [at(5, 10), fk('\\<X1Mouse>'), at(8, 3, 'drag'), fk('\\<X1Drag>\\<X1Release>')],
    'x1_jumps': ['normal! 40G', 'normal! 10G', at(5, 10), fk('\\<X1Mouse>')],
    'x1_visual': [fk('vj'), at(8, 2), fk('\\<X2Mouse>')],
    'x1_api': [at(5, 10, 'press', 'x1'), 'let g:c = keytrans(getcharstr())', CL],
    'x2_api_drag': [at(5, 10, 'press', 'x2'), at(8, 3, 'drag', 'x2'), at(8, 3, 'release', 'x2'), 'let g:c = keytrans(getcharstr() .. getcharstr() .. getcharstr())', CL],
    'x1_api_bad': [at(5, 10, 'up', 'x1')],
    'x1_api_double': [at(5, 10, 'press', 'x1'), at(5, 10, 'release', 'x1'), at(5, 10, 'press', 'x1'), 'let g:c = keytrans(getcharstr() .. getcharstr() .. getcharstr())', CL],
    'x1_insert': [at(5, 10), fk('i\\<X1Mouse>X\\<Esc>'), GLM],
    'move': [at(5, 10), fk('\\<MouseMove>')],
    'move_insert': [at(5, 10), fk('i\\<MouseMove>X\\<Esc>'), GLM],
    'move_visual': [fk('vj'), at(8, 2), fk('\\<MouseMove>')],
    'move_pending': [at(5, 10), fk('d\\<MouseMove>j')],
    'move_map': ['set mousemoveevent', 'nnoremap <MouseMove> <Cmd>let g:c = "moved"<CR>', 'let g:c = ""', at(5, 10),
                 fk('\\<MouseMove>', 'xt'), CL],
    'op_click': [at(5, 10), fk('d\\<LeftMouse>'), GLM],
    'op_click_down': ['normal! 2G', at(8, 3), fk('d\\<LeftMouse>'), GLM],
    'op_yank': [at(3, 6), fk('y\\<LeftMouse>'), 'echo getreg(\'"\') getregtype(\'"\')'],
    'op_change': ['normal! 0', at(0, 8), fk('c\\<LeftMouse>X\\<Esc>'), GLM],
    'op_release': [at(5, 10), fk('d\\<LeftMouse>\\<LeftRelease>'), GLM],
    'op_drag': [at(5, 10), fk('d\\<LeftMouse>'), at(7, 4, 'drag'), fk('\\<LeftDrag>\\<LeftRelease>'), GLM],
    'op_double': [at(5, 10), fk('d\\<2-LeftMouse>'), GLM],
    'op_right': [at(5, 10), fk('d\\<RightMouse>'), GLM],
    'op_middle': [at(5, 10), fk('d\\<MiddleMouse>'), GLM],
    'op_wheel': [at(5, 10), fk('d\\<ScrollWheelDown>'), GLM],
    'op_v': [at(5, 10), fk('dv\\<LeftMouse>'), GLM],
    'op_other_win': [at(15, 10), fk('d\\<LeftMouse>'), GLM],
    'middle_drag': [at(5, 10), fk('\\<MiddleDrag>\\<MiddleRelease>')],
    'middle_normal': ['let g:loaded_clipboard_provider = 1', 'let @" = "QQ"', at(5, 10), fk('\\<MiddleMouse>'), GLM],
    'middle_normal_line': ['let g:loaded_clipboard_provider = 1', 'let @" = "QQ\\n"', at(5, 10), fk('\\<MiddleMouse>'), GLM],
    'middle_normal_eol': ['let g:loaded_clipboard_provider = 1', 'let @" = "QQ"', at(5, 70), fk('\\<MiddleMouse>'), GLM],
    'middle_normal_below': ['let g:loaded_clipboard_provider = 1', 'let @" = "QQ\\n"', 'normal! 60Gzb', at(22, 10), fk('\\<MiddleMouse>'), 'echo getline(58, "$")'],
    'middle_past_bottom': ['4,$delete', 'let g:loaded_clipboard_provider = 1', 'let @" = "QQ\\n"', 'normal! gg', at(10, 3),
                           fk('\\<MiddleMouse>'), GLM],
    'middle_past_bottom_char': ['4,$delete', 'let g:loaded_clipboard_provider = 1', 'let @" = "QQ"', 'normal! gg', at(10, 3),
                                fk('\\<MiddleMouse>'), GLM],
    'left_past_bottom': ['4,$delete', 'normal! gg', at(10, 3), fk('\\<LeftMouse>x'), GLM],
    'middle_reg_count': ['let @a = "QQ"', at(5, 10), fk('\\"a3\\<MiddleMouse>'), GLM],
    'middle_redo': ['let @a = "QQ"', at(5, 10), fk('\\"a\\<MiddleMouse>j.'), GLM],
    'middle_fixindent': ['let @a = "QQ\\n"', at(5, 10), fk('\\"a\\<C-MiddleMouse>'), GLM],
    'middle_insert': ['let g:loaded_clipboard_provider = 1', 'let @" = "QQ"', at(5, 10), fk('i\\<MiddleMouse>X\\<Esc>'), GLM],
    'middle_insert_line': ['let g:loaded_clipboard_provider = 1', 'let @" = "QQ\\n"', at(5, 10), fk('i\\<MiddleMouse>X\\<Esc>'), GLM],
    'middle_insert_redo': ['let g:loaded_clipboard_provider = 1', 'let @" = "QQ"', at(5, 10), fk('i\\<MiddleMouse>X\\<Esc>j.'), GLM],
    'middle_ctrlo': ['let @a = "QQ"', at(5, 10), fk('i\\<C-O>\\"a\\<MiddleMouse>X\\<Esc>'), GLM],
    'middle_replace': ['let g:loaded_clipboard_provider = 1', 'let @" = "QQ"', at(5, 10), fk('R\\<MiddleMouse>X\\<Esc>'), GLM],
    'middle_select': ['let g:loaded_clipboard_provider = 1', 'let @" = "QQ"', 'normal! 6G4|', at(5, 10),
                      fk('gh\\<S-Right>\\<MiddleMouse>'), GLM],
    'select_click': ['set selectmode=mouse', at(5, 10), fk('\\<LeftMouse>'), fk('X\\<Esc>'), GLM],
    'select_drag': ['set selectmode=mouse', at(5, 10), fk('\\<LeftMouse>'), at(5, 16, 'drag'),
                    fk('\\<LeftDrag>\\<LeftRelease>X\\<Esc>'), GLM],
    'select_double': ['set selectmode=mouse', at(5, 10), fk('\\<2-LeftMouse>X\\<Esc>'), GLM],
    'select_triple': ['set selectmode=mouse', at(5, 10), fk('\\<3-LeftMouse>X\\<Esc>'), GLM],
    'select_right': ['set selectmode=mouse', 'normal! 6G4|', at(5, 20), fk('gh\\<RightMouse>X\\<Esc>'), GLM],
    'select_click_out': ['normal! 6G4|', at(8, 3), fk('gh\\<S-Right>\\<LeftMouse>'), GLM],
    'select_shift': ['normal! 6G4|', at(8, 3), fk('gh\\<S-LeftMouse>')],
    'select_x1': ['normal! 6G4|', at(8, 3), fk('gh\\<S-Right>\\<X1Mouse>X\\<Esc>'), GLM],
    'move_event': ['set mousemoveevent', at(5, 10), fk('\\<MouseMove>')],
    'move_event_insert': ['set mousemoveevent', at(5, 10), fk('i\\<MouseMove>X\\<Esc>'), GLM],
    'move_event_visual': ['set mousemoveevent', fk('vj'), at(8, 2), fk('\\<MouseMove>')],
    'move_map_insert': ['set mousemoveevent', 'inoremap <MouseMove> <Cmd>let g:c = "moved"<CR>', 'let g:c = ""', at(5, 10),
                        fk('i\\<MouseMove>\\<Esc>', 'xt'), CL],
    'move_getchar': ['set mousemoveevent', at(5, 10), 'call feedkeys("\\<MouseMove>")', 'let g:c = keytrans(getcharstr())', CL],
    'middle_insert_dot': ['normal! ifoo', at(5, 10), fk('a\\<Esc>\\".\\<MiddleMouse>'), GLM],
    'middle_visual_reg': ['let g:loaded_clipboard_provider = 1', 'let @a = "zz"', fk('v'), at(5, 10), fk('\\"a\\<MiddleMouse>'), GLM],
    'ctrl_right': [at(5, 10), fk('\\<C-RightMouse>')],
    'ctrl_middle': [at(5, 10), fk('\\<C-MiddleMouse>')],
}

cases = []
if sys.argv[1:] == ['modes']:
    for setup in ('one', 'split'):
        for name, steps in MODES.items():
            cases.append('\n'.join(SETUPS[setup] + ['redraw'] + steps + [ECHO]))
elif sys.argv[1:] == ['readers']:
    for setup in ('one', 'split'):
        for name, steps in READERS.items():
            cases.append('\n'.join(SETUPS[setup] + ['redraw'] + steps + [ECHO]))
elif sys.argv[1:] == ['input']:
    for setup in ('one', 'split'):
        for name, steps in INPUT.items():
            cases.append('\n'.join(SETUPS[setup] + ['redraw'] + steps + [ECHO]))
else:
    for setup, lines in SETUPS.items():
        for name, steps in STEPS.items():
            cases.append('\n'.join(lines + ['redraw'] + steps + [ECHO]))
print('\n"---\n'.join(cases))
