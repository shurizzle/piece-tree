#!/usr/bin/env python3
"""Writes the corpus `winbar`: the 'winbar' option (global-local values, `:set`, `:setlocal`, `:setglobal`, `:setlocal <`), the
window bar heights and layout (`winheight()`, `win_screenpos()`, `getwininfo()`, `:resize`, `CTRL-W =`, 'laststatus',
'cmdheight', splits, `E36`), floats with a window bar, `getmousepos()` over a window bar, `nvim_eval_statusline()` with
`use_winbar` and the errors of a bad value.

Usage: python3 -I tools/winbar_cases.py > crates/rim/src/editor/script/cases/winbar.vim
Then record Neovim's answers: python3 -I tools/vimscript_oracle.py crates/rim/src/editor/script/cases/winbar.vim
"""
import sys

ST = [
    "function! St() abort",
    "  return [winnr(), winheight(0), winwidth(0), win_screenpos(0), &winbar, &l:winbar, &g:winbar,",
    "  \\ map(range(1, winnr('$')), {_, w -> [w, winheight(w), winwidth(w), win_screenpos(w),",
    "  \\ getwininfo(win_getid(w))[0].height, getwininfo(win_getid(w))[0].width, getwininfo(win_getid(w))[0].winbar]})]",
    "endfunction",
]

HELPERS = [
    "function! Mouse() abort",
    "  let m = getmousepos()",
    "  return [m.screenrow, m.screencol, m.winid, m.winrow, m.wincol, m.line, m.column, m.coladd]",
    "endfunction",
    "function! Ev(fmt, opts) abort",
    "  let d = nvim_eval_statusline(a:fmt, a:opts)",
    "  return type(d) == v:t_dict ? [d.str, d.width, map(get(d, 'highlights', []), {_, h -> [h.start, h.group, h.groups]})] : d",
    "endfunction",
]

T = ["call setline(1, ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight'])", "redraw"]


def case(*lines):
    return "\n".join(list(lines) + T + ["echo St()"])


CASES = [
    # option values: global-local, `:set`, `:setlocal`, `:setglobal`
    case("set winbar=G"),
    case("setlocal winbar=L"),
    case("set winbar=G", "setlocal winbar=L"),
    case("set winbar=G", "setlocal winbar=L", "setlocal winbar<"),
    case("set winbar=G", "setlocal winbar=L", "setglobal winbar=G2"),
    case("set winbar=G", "setlocal winbar=L", "set winbar=H"),
    case("set winbar=G", "setlocal winbar=L", "set winbar="),
    case("set winbar=G", "set winbar&"),
    case("set winbar=G", "setlocal winbar&"),
    case("set winbar=G", "let &winbar = 'A'", "let &l:winbar = 'B'", "let &g:winbar = 'C'"),
    case("set winbar=G", "echo exists('+winbar') exists('&winbar') &winbar"),
    case("set winbar=G", "setlocal winbar=L", "split", "echo St()", "wincmd w", "echo St()"),
    case("set winbar=G", "setlocal winbar=L", "vsplit", "echo St()", "wincmd w", "echo St()"),
    case("setlocal winbar=L", "new", "echo St()", "wincmd w", "echo St()"),
    case("set winbar=G", "set winbar? | setlocal winbar? | setglobal winbar?"),
    case("set winbar=G", "setlocal winbar=L", "set winbar? | setlocal winbar? | setglobal winbar?"),
    # errors of a bad value: check_stl_option
    "\n".join([
        "set winbar=ok",
        "try | set winbar=%{ | catch | echo v:exception | endtry",
        "echo &winbar &l:winbar &g:winbar",
        "try | let &winbar = '%{' | catch | echo v:exception | endtry",
        "echo &winbar &l:winbar &g:winbar",
        "try | setlocal winbar=%1%{ | catch | echo v:exception | endtry",
        "echo &winbar &l:winbar &g:winbar",
        "try | set winbar=%999999999999 | catch | echo v:exception | endtry",
        "echo &winbar",
        "set winbar=%!echo 'x'",
        "echo &winbar",
    ]),
    # heights and layout
    case("set winbar=G", "split"),
    case("set winbar=G", "split", "split"),
    case("set winbar=G", "vsplit"),
    case("set winbar=G", "vsplit", "split"),
    case("set winbar=G", "split", "set winbar="),
    case("set winbar=G", "split", "wincmd j", "setlocal winbar="),
    case("set winbar=G", "split", "wincmd j", "setlocal winbar=L", "echo St()", "wincmd k", "set winbar=", "echo St()"),
    case("set winbar=G", "split", "resize 5"),
    case("set winbar=G", "split", "resize 3"),
    case("set winbar=G", "split", "resize 1"),
    case("set winbar=G", "split", "wincmd j", "resize 1"),
    case("set winbar=G", "split", "wincmd j", "setlocal winbar=L", "wincmd ="),
    case("set noequalalways | set winbar=G | split | setlocal winbar=L | wincmd j | setlocal winbar=", "echo St()", "wincmd =", "echo St()"),
    case("set winbar=G", "set laststatus=0", "split"),
    case("set winbar=G", "set laststatus=2", "split"),
    case("set winbar=G", "set cmdheight=3", "split"),
    case("set winbar=G", "set cmdheight=0", "split"),
    case("set winbar=G", "split", "set winfixheight", "split"),
    case("set winbar=G", "split", "only"),
    case("set winbar=G", "split", "wincmd j", "close"),
    # E36: no room for the bar
    case("set winbar= | set equalalways | split | split | split | split | split | split | split | split | split | split | split",
         "try | set winbar=test | catch | echo v:exception | endtry", "echo St()"),
    case("set winbar= | split | split | split | split | split | split | split | split | split | split | split",
         "try | set winbar=test | catch | echo v:exception | endtry", "echo St()"),
    case("set winbar=G | split | split | split | split | split | split | split | split | split | split", "try | split | catch | echo v:exception | endtry", "echo St() v:errmsg"),
    case("set winbar= | set winheight=1 | split | split | split | split | split | split",
         "try | set winbar=test | catch | echo v:exception | endtry", "echo St()"),
    # floats
    "\n".join(["set winbar=G",
               "let w = nvim_open_win(0, 0, {'relative': 'editor', 'row': 2, 'col': 10, 'height': 7, 'width': 30})",
               "echo getwininfo(w)[0].height getwininfo(w)[0].winbar nvim_win_get_config(w).height",
               "call win_execute(w, 'setlocal winbar=bar')",
               "echo getwininfo(w)[0].height getwininfo(w)[0].winbar nvim_win_get_config(w).height &l:winbar",
               "call win_execute(w, 'setlocal winbar=')",
               "echo getwininfo(w)[0].height getwininfo(w)[0].winbar nvim_win_get_config(w).height"] + T + ["echo St()"]),
    "\n".join(["set winbar=G",
               "let w = nvim_open_win(0, 0, {'relative': 'editor', 'row': 2, 'col': 10, 'height': 1, 'width': 30})",
               "try | call win_execute(w, 'setlocal winbar=bar') | catch | echo v:exception | endtry",
               "echo getwininfo(w)[0].height getwininfo(w)[0].winbar v:errmsg"] + T + ["echo St()"]),
    "\n".join(["set winbar=G",
               "let w = nvim_open_win(0, 0, {'relative': 'editor', 'row': 2, 'col': 10, 'height': 2, 'width': 30})",
               "call win_execute(w, 'setlocal winbar=bar')",
               "echo getwininfo(w)[0].height getwininfo(w)[0].winbar nvim_win_get_height(w)",
               "call win_execute(w, 'setlocal winbar=')",
               "echo getwininfo(w)[0].height getwininfo(w)[0].winbar nvim_win_get_height(w)"]),
    # a float does not take the global value, nor the local value of the window it opens over
    "\n".join(["set winbar=G", "setlocal winbar=L",
               "let w = nvim_open_win(0, 0, {'relative': 'editor', 'row': 2, 'col': 10, 'height': 5, 'width': 30})",
               "echo &winbar &l:winbar &g:winbar getwininfo(w)[0].winbar getwininfo(w)[0].height",
               "call win_execute(w, 'echo &winbar &l:winbar &g:winbar')"]),
    "\n".join(["set winbar=G", "let w = nvim_open_win(0, 0, {'relative': 'editor', 'row': 2, 'col': 10, 'height': 5, 'width': 30})",
               "call win_execute(w, 'setlocal winbar=B')",
               "call nvim_win_set_config(w, {'height': 3})",
               "echo getwininfo(w)[0].height getwininfo(w)[0].winbar nvim_win_get_config(w).height"]),
    "\n".join(["set winbar=G", "split | setlocal winbar=L",
               "let w = nvim_open_win(0, 0, {'relative': 'window', 'win': win_getid(), 'row': 1, 'col': 1, 'height': 4, 'width': 10})",
               "call win_execute(w, 'setlocal winbar=F')",
               "echo map(getwininfo(), {_, d -> [d.winnr, d.height, d.winbar, d.pos == []}])"]),
    # getmousepos() over a window bar
    "\n".join(["set winbar=W"] + T + [
        "call nvim_input_mouse('left', 'press', '', 0, 0, 3)",
        "echo Mouse()",
        "call nvim_input_mouse('left', 'release', '', 0, 0, 3)",
    ]),
    "\n".join(["set winbar=W", "split"] + T + [
        "call nvim_input_mouse('left', 'press', '', 0, 0, 3)",
        "echo Mouse() win_getid()",
        "call nvim_input_mouse('left', 'release', '', 0, 0, 3)",
        "call nvim_input_mouse('left', 'press', '', 0, 12, 3)",
        "echo Mouse() win_getid()",
        "call nvim_input_mouse('left', 'release', '', 0, 12, 3)",
    ]),
    "\n".join(["let g:clicked = []",
               "function! Cb(minwid, clicks, button, mods) abort",
               "  call add(g:clicked, [a:minwid, a:clicks, a:button, a:mods])",
               "endfunction",
               "set winbar=x%@Cb@yy"] + T + [
        "call nvim_input_mouse('left', 'press', '', 0, 0, 2)",
        "echo g:clicked Mouse()",
    ]),
    "\n".join(["let g:clicked = []",
               "function! Cb(minwid, clicks, button, mods) abort",
               "  call add(g:clicked, [a:minwid, a:clicks, a:button, a:mods])",
               "endfunction",
               "set winbar=%%=y%@Cb@zz"] + T + [
        "call nvim_input_mouse('left', 'press', '', 0, 0, 77)",
        "echo g:clicked Mouse()",
    ]),
    "\n".join(["set winbar=G",
               "let w = nvim_open_win(0, 0, {'relative': 'editor', 'row': 2, 'col': 10, 'height': 5, 'width': 30})",
               "call win_execute(w, 'setlocal winbar=B')"] + T + [
        "call nvim_input_mouse('left', 'press', '', 0, 2, 12)",
        "echo Mouse() win_getid()",
    ]),
    # nvim_eval_statusline() with use_winbar
    "\n".join(["set winbar=%#WinBar#X%=Y"] + T + [
        "echo Ev('%#WinBar#X%=Y', {'use_winbar': v:true})",
        "echo Ev('%#WinBar#X%=Y', {'use_winbar': v:true, 'maxwidth': 10})",
        "echo Ev('%#WinBar#X%=Y', {'use_winbar': v:true, 'maxwidth': 3})",
        "echo Ev('abc%<def', {'use_winbar': v:true, 'maxwidth': 5})",
        "echo Ev('x%=y', {'use_winbar': v:true, 'fillchar': '-'})",
        "echo Ev('%#A#x%#B#y%#C#z', {'use_winbar': v:true, 'highlights': v:true})",
        "echo Ev('x', {'use_winbar': v:true, 'use_tabline': v:true})",
        "echo Ev('%{1+}', {'use_winbar': v:true})",
    ]),
    "\n".join(["set winbar=Global", "setlocal winbar=Local", "split", "wincmd j"] + T + [
        "let g:other = win_getid()",
        "wincmd k",
        "echo Ev('bar', {'use_winbar': v:true})",
        "echo Ev('bar', {'use_winbar': v:true, 'winid': g:other})",
        "echo Ev('bar', {'use_winbar': v:true, 'winid': g:other, 'highlights': v:true})",
    ]),
    # the OptionSet event of a global-local option
    "\n".join([
        "let g:os = []",
        "au OptionSet winbar call add(g:os, [expand('<amatch>'), v:option_old, v:option_new, v:option_type])",
        "set winbar=G",
        "setlocal winbar=L",
        "set winbar=",
        "echo g:os",
    ]),
]


def with_helpers(c):
    if "function! St()" not in c:
        c = "\n".join(ST + [c])
    if not ("function! Mouse()" in c or "function! Ev(" in c):
        c = "\n".join(HELPERS + [c])
    return c


if __name__ == "__main__":
    sys.stdout.write('\n"---\n'.join(with_helpers(c) for c in CASES) + "\n")
