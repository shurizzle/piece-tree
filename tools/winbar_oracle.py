#!/usr/bin/env python3
"""Records what Neovim draws for 'winbar' (`win_redr_winbar`, `win_redr_custom`: `%=`, `%#Group#`, `%<`, `WinBar` against
`WinBarNC`, 'fillchars' `wbr`, splits, tab pages, the `%@func@` mouse clicks and floating windows) as
`crates/rim/src/editor/winbar.cases`.

Usage: python3 -I tools/winbar_oracle.py crates/rim/src/editor/winbar.cases
Each case is sourced in a fresh `nvim --embed` with a UI attached (`tools/nvim_ui.py`, 24x80) and rows 1 to 23 are recorded, as
`tools/float_oracle.py` does; the test `winbar_draws_as_neovim_does` sources the same script in rim. Needs `nvim` 0.12.7
(`NVIM=<path>`).
"""
import os, sys
from concurrent.futures import ThreadPoolExecutor

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import float_oracle, visual_oracle as V

TEXT = ["call setline(1, ['alpha beta', 'gamma delta', 'epsilon zeta', 'eta theta', 'iota kappa'])", "set nonu noru nosc"]

HI = ["hi WinBar ctermfg=1 ctermbg=3 cterm=bold guifg=Red guibg=Yellow gui=bold",
      "hi WinBarNC ctermfg=2 ctermbg=4 guifg=Green guibg=Blue"]

CLICK = ["let g:n = 0",
         "function! Cb(minwid, clicks, button, mods) abort",
         "  let g:n += 1",
         "  call setline(1, 'clicks=' . g:n . ' win=' . winnr())",
         "endfunction"]

FLOAT = "let w = nvim_open_win(0, %s, {'relative': 'editor', 'row': 2, 'col': 10, 'height': 5, 'width': 30})"
LONG = ["call setline(1, map(range(1, 21), {_, i -> 'L' . i}))", "set nonu noru nosc"]

CASES = [
    TEXT + ["set winbar=hello"],
    TEXT + HI + ["set winbar=%#WinBar#hello%=world"],
    TEXT + HI + ["set winbar=plain%=right"],
    TEXT + HI + ["set winbar=G", "split"],
    TEXT + HI + ["set winbar=G", "split", "wincmd j", "setlocal winbar=L"],
    TEXT + HI + ["set winbar=G", "vsplit", "wincmd l", "setlocal winbar=R"],
    TEXT + HI + ["set winbar=G", "split", "wincmd j", "setlocal winbar="],
    TEXT + ["set winbar=G", "split", "wincmd j", "set winbar="],
    TEXT + ["set winbar=abc%<defghij", "vsplit", "vertical resize 6"],
    TEXT + ["set winbar=abc%<defghij", "vsplit", "vertical resize 12"],
    TEXT + ["set winbar=日本語日本語%<xyz", "vsplit", "vertical resize 8"],
    TEXT + ["set winbar=日本語日本語%<xyz", "vsplit", "vertical resize 5"],
    TEXT + ["set winbar=a%=b"],
    TEXT + ["set fillchars=wbr:.", "set winbar=a%=b"],
    TEXT + ["set fillchars=wbr:#", "set winbar=a%=b"],
    TEXT + ["set fillchars=wbr:-", "set winbar=a%=b"],
    TEXT + ["set fillchars=wbr:│", "set winbar=a%=b"],
    TEXT + ["set winbar=a%<%=b"],
    TEXT + HI + ["set winbar=%#Custom#left%#WinBar#right", "hi Custom ctermfg=5 ctermbg=6 guifg=Magenta guibg=Cyan"],
    TEXT + HI + ["set winbar=%#Custom#left%#WinBar#right"],
    TEXT + ["set winbar=%{1+1}-%{g:x}%-0|%l.%c %p%%%n%m", "let g:x = 'v'"],
    TEXT + ["let g:x = 'one'", "set winbar=%{g:x}%=", "let g:x = 'two'"],
    TEXT + ["set winbar=%n%m%r%h%w %f"],
    TEXT + ["set winbar=W", "set showtabline=2", "tabnew"],
    TEXT + ["set winbar=W%=X", "set showtabline=2", "tabnew", "tabnew"],
    TEXT + ["set winbar=W", "set laststatus=0", "split"],
    TEXT + ["set winbar=W", "set laststatus=1", "split"],
    TEXT + ["set winbar=W", "set laststatus=2", "split"],
    TEXT + ["set winbar=W", "set cmdheight=2", "split"],
    TEXT + ["set winbar=W", "split", "resize 5", "wincmd j", "setlocal winbar=L"],
    TEXT + ["set winbar=W", "split", "wincmd j", "setlocal winbar=L", "wincmd ="],
    TEXT + ["set winbar=W", "split", "wincmd j", "setlocal winbar=L", "only"],
    TEXT + ["set winbar=W", "split", "wincmd j", "setlocal winbar=L", "normal! 2G"],
    TEXT + ["set winbar=W", "set equalalways", "split | split | split", "wincmd t"],
    TEXT + ["set winbar=W", "vsplit", "split", "wincmd b"],
    TEXT + ["set winbar=W", "set winhl=WinBar:Search"],
    TEXT + HI + ["set winbar=G", "setlocal winhl=WinBar:Search,WinBarNC:Visual", "split", "wincmd j", "setlocal winbar=L"],
    # floats
    TEXT + ["set winbar=G"] + [FLOAT % "0", "call win_execute(w, 'setlocal winbar=bar')"],
    TEXT + HI + [FLOAT % "0", "call win_execute(w, 'setlocal winbar=%#WinBar#f%=o')"],
    TEXT + HI + [FLOAT % "1", "call win_execute(w, 'setlocal winbar=%#WinBar#f%=o')"],
    TEXT + ["set winbar=G"] + [FLOAT % "1", "call win_execute(w, 'setlocal winbar=f%=o')"],
    TEXT + ["set winbar=G"] + [FLOAT % "0", "call win_execute(w, 'setlocal winbar=abcdef%<ghijkl')", "call nvim_win_set_config(w, {'width': 8})"],
    TEXT + ["set winbar=G"] + [FLOAT % "0", "call win_execute(w, 'setlocal winbar=日本語日本語')", "call nvim_win_set_config(w, {'width': 8})"],
    "\n".join(TEXT + ["set winbar=G", FLOAT % "0", "call win_execute(w, 'setlocal winbar=bar')", "let w2 = nvim_open_win(0, 0, {'relative': 'editor', 'row': 9, 'col': 5, 'height': 3, 'width': 20})", "call win_execute(w2, 'setlocal winbar=bar2')"]).split("\n"),
    # a click on a `%@func@` region
    TEXT + CLICK + ["set winbar=x%@Cb@yy", '"mouse left press - 0 2'],
    TEXT + CLICK + ["set winbar=x%@Cb@yy%=z%@Cb@", '"mouse left press - 0 77'],
    TEXT + CLICK + ["set winbar=G", "split", "wincmd j", "setlocal winbar=L%@Cb@", '"mouse left press - 12 2'],
    TEXT + CLICK + ["set winbar=G", "split", "wincmd j", "setlocal winbar=L%@Cb@", '"mouse left press - 0 2'],
    TEXT + CLICK + ["set winbar=%@Cb@", '"mouse left press - 0 0'],
    TEXT + ["let &winbar = \"%{repeat('x', 200)}\"", "vsplit", "vertical resize 20"],
    TEXT + ["let &winbar = \"%{repeat('x', 200)}%<end\"", "vsplit", "vertical resize 20"],
    TEXT + ["let &winbar = \"a\tb\""],
    TEXT + ["set winbar=%#NonExistent#x"],
    TEXT + ["set winbar=%1x%2y%*z"],
    TEXT + ["set winbar=one", "setlocal winbar=two", "set winbar="],
    # a float's own status line, inside its border, below its height
    TEXT + [FLOAT % "0", "call win_execute(w, 'setlocal statusline=STAT')"],
    TEXT + [FLOAT % "1", "call win_execute(w, 'setlocal statusline=STAT')"],
    TEXT + ["let w = nvim_open_win(0, 0, {'relative': 'editor', 'row': 2, 'col': 10, 'height': 5, 'width': 30, 'border': 'single'})", "call win_execute(w, 'setlocal statusline=STAT')"],
    TEXT + [FLOAT % "0", "call win_execute(w, 'setlocal winbar=BAR statusline=STAT')"],
    TEXT + ["let w = nvim_open_win(0, 0, {'relative': 'editor', 'row': 2, 'col': 10, 'height': 5, 'width': 30, 'border': 'single'})", "call win_execute(w, 'setlocal winbar=BAR statusline=STAT')"],
    TEXT + ["set laststatus=0", FLOAT % "0", "call win_execute(w, 'setlocal statusline=STAT')"],
    TEXT + ["set laststatus=1", FLOAT % "0", "call win_execute(w, 'setlocal statusline=STAT')"],
    TEXT + ["set laststatus=3", FLOAT % "0", "call win_execute(w, 'setlocal statusline=STAT')"],
    TEXT + ["set laststatus=3", "let w = nvim_open_win(0, 1, {'relative': 'editor', 'row': 2, 'col': 10, 'height': 5, 'width': 30})", "call win_execute(w, 'setlocal statusline=STAT')"],
    TEXT + HI + ["let w = nvim_open_win(0, 0, {'relative': 'editor', 'row': 2, 'col': 10, 'height': 5, 'width': 30})", "call win_execute(w, 'setlocal statusline=%#WinBar#abc%=def')"],
    TEXT + [FLOAT % "0", "call win_execute(w, 'setlocal statusline=STAT')", "set laststatus=0"],
    TEXT + [FLOAT % "0", "call win_execute(w, 'setlocal statusline=STAT')", "set laststatus=3"],
    TEXT + [FLOAT % "0", "call win_execute(w, 'setlocal statusline=STAT')", "call nvim_win_set_config(w, {'relative': 'editor', 'row': 2, 'col': 10, 'style': 'minimal'})"],
    TEXT + ["let w = nvim_open_win(0, 0, {'relative': 'editor', 'row': 20, 'col': 0, 'height': 5, 'width': 10})", "call win_execute(w, 'setlocal statusline=STAT')"],
    TEXT + [FLOAT % "0", "call win_execute(w, 'setlocal statusline=')"],
    # clicks on a float: its text, its window bar and its status line
    TEXT + CLICK + [FLOAT % "0", "call win_execute(w, 'setlocal winbar=x%@Cb@yy')", '"mouse left press - 2 11'],
    TEXT + CLICK + [FLOAT % "1", "call win_execute(w, 'setlocal winbar=x%@Cb@yy')", '"mouse left press - 2 11'],
    TEXT + CLICK + [FLOAT % "0", "call win_execute(w, 'setlocal winbar=x%@Cb@yy')", '"mouse left press - 2 10'],
    TEXT + [FLOAT % "0", "call win_execute(w, 'setlocal statusline=%l.%c')", '"mouse left press - 3 11'],
    LONG + [FLOAT % "0", "call win_execute(w, 'setlocal statusline=%l:%c')", '"mouse left press - 7 11'],
    LONG + ["let w = nvim_open_win(0, 0, {'relative': 'editor', 'row': 2, 'col': 10, 'height': 5, 'width': 20, 'border': 'single'})", "call win_execute(w, 'setlocal statusline=%l:%c')", '"mouse left press - 8 12'],
    TEXT + ["let w = nvim_open_win(0, 0, {'relative': 'editor', 'row': 2, 'col': 10, 'height': 5, 'width': 30, 'focusable': v:false})", '"mouse left press - 3 11'],
    # a right click on the status line of a float: no pop-up menu, a Visual area in the current window (the keep-focus path)
    # (the float has a buffer of its own, so a Visual area of the layout buffer is not drawn in it)
    LONG + ["set hidden statusline=%{mode()}=%l:%c", "enew", "call setline(1, ['F1','F2','F3','F4'])", FLOAT % "0", "buffer 1", "call win_execute(w, 'setlocal winbar=BAR statusline=STAT')", '"mouse right press - 7 11'],
    LONG + ["set hidden mousemodel=popup statusline=%{mode()}=%l:%c", "enew", "call setline(1, ['F1','F2','F3','F4'])", FLOAT % "0", "buffer 1", "call win_execute(w, 'setlocal winbar=BAR statusline=STAT')", '"mouse right press - 7 11'],
    LONG + ["set hidden mousemodel=extend statusline=%{mode()}=%l:%c", "enew", "call setline(1, ['F1','F2','F3','F4'])", FLOAT % "0", "buffer 1", "call win_execute(w, 'setlocal winbar=BAR statusline=STAT')", '"mouse right press - 7 11'],
    LONG + ["set hidden mouse=n statusline=%{mode()}=%l:%c", "enew", "call setline(1, ['F1','F2','F3','F4'])", FLOAT % "0", "buffer 1", "call win_execute(w, 'setlocal winbar=BAR statusline=STAT')", '"mouse right press - 7 11'],
    LONG + ["set hidden mouse=v statusline=%{mode()}=%l:%c", "enew", "call setline(1, ['F1','F2','F3','F4'])", FLOAT % "0", "buffer 1", "call win_execute(w, 'setlocal winbar=BAR statusline=STAT')", '"mouse right press - 7 11'],
    LONG + ["set hidden statusline=%l:%c", "let m = win_getid()", FLOAT % "1", "call win_execute(m, 'enew')", "call win_execute(w, 'setlocal winbar=BAR statusline=%{mode()}=%l:%c')", '"mouse right press - 7 11'],
    LONG + ["set hidden statusline=%{mode()}=%l:%c winbar=G", "enew", "call setline(1, ['F1','F2','F3','F4'])", FLOAT % "0", "buffer 1", "call win_execute(w, 'setlocal winbar=BAR statusline=STAT')", '"mouse right press - 7 11'],
    LONG + ["set hidden statusline=%l:%c", "split", "wincmd j", "enew", "call setline(1, ['B1','B2','B3','B4'])", "enew", "call setline(1, ['F1','F2','F3','F4'])", FLOAT % "0", "buffer 2", "call win_execute(w, 'setlocal winbar=BAR statusline=STAT')", '"mouse right press - 7 11'],
    LONG + ["set hidden statusline=%{mode()}=%l:%c", "enew", "call setline(1, ['F1','F2','F3','F4'])", FLOAT % "0", "buffer 1", "call win_execute(w, 'setlocal winbar=BAR statusline=STAT')", '"mouse right press A 7 11'],
    LONG + ["set hidden statusline=%{mode()}=%l:%c", "enew", "call setline(1, ['F1','F2','F3','F4'])", FLOAT % "0", "buffer 1", "call win_execute(w, 'setlocal winbar=BAR statusline=STAT')", "call setpos('.', [0,1,1,0])", "normal! v", "call setpos('.', [0,9,2,0])", '"mouse right press - 7 11'],
    # Insert mode: the mouse starts Visual mode and `do_mouse` stuffs `Ctrl+O`, which leaves Insert; after the Visual command
    # (a yank, a delete or Esc) Insert resumes. The `x` makes the mode and the cursor after the restart visible.
    LONG + ["set hidden laststatus=2 showmode statusline=%{mode()}=%l:%c", "enew", "call setline(1, ['F1','F2','F3','F4'])", FLOAT % "0", "buffer 1", "call win_execute(w, 'setlocal winbar=BAR statusline=STAT')", '"key i', '"mouse right press - 7 11', '"key y', '"key x'],
    LONG + ["set hidden laststatus=2 showmode statusline=%{mode()}=%l:%c", "enew", "call setline(1, ['F1','F2','F3','F4'])", FLOAT % "0", "buffer 1", "call win_execute(w, 'setlocal winbar=BAR statusline=STAT')", '"key i', '"mouse right press - 7 11', '"key d', '"key x'],
    LONG + ["set hidden laststatus=2 showmode statusline=%{mode()}=%l:%c", "enew", "call setline(1, ['F1','F2','F3','F4'])", FLOAT % "0", "buffer 1", "call win_execute(w, 'setlocal winbar=BAR statusline=STAT')", '"key i', '"mouse right press - 7 11', '"key \x1b', '"key x'],
    LONG + ["set hidden laststatus=2 showmode statusline=%{mode()}=%l:%c", "enew", "call setline(1, ['F1','F2','F3','F4'])", FLOAT % "0", "buffer 1", "call win_execute(w, 'setlocal winbar=BAR statusline=STAT')", '"key i', '"mouse left press - 4 12', '"mouse left drag - 6 14', '"mouse left release - 6 14', '"key y', '"key x'],
    LONG + ["set hidden laststatus=2 showmode statusline=%{mode()}=%l:%c", '"key i', '"mouse left press - 4 12', '"mouse left drag - 6 14', '"key y', '"key x'],
    LONG + ["set hidden laststatus=2 showmode mousemodel=extend statusline=%{mode()}=%l:%c", '"key i', '"mouse right press - 4 12', '"key y', '"key x'],
    LONG + ["set hidden laststatus=2 showmode mousemodel=extend statusline=%{mode()}=%l:%c", '"key i', '"mouse right press - 4 12', '"key \x1b', '"key x'],
    LONG + ["set hidden laststatus=2 showmode mousemodel=extend statusline=%{mode()}=%l:%c", '"key i', '"mouse right press - 4 12', '"key d', '"key x'],
]

if __name__ == "__main__":
    with ThreadPoolExecutor(6) as ex:
        res = [r for r in ex.map(float_oracle.job, CASES) if r]
    open(sys.argv[1], "w").write("".join("\t".join(["¦".join(V.esc(x) for x in l), "¦".join(V.esc(x) for x in rows)]) + "\n" for l, rows in res))
    print(len(res), "of", len(CASES))
