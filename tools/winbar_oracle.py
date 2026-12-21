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
]

if __name__ == "__main__":
    with ThreadPoolExecutor(6) as ex:
        res = [r for r in ex.map(float_oracle.job, CASES) if r]
    open(sys.argv[1], "w").write("".join("\t".join(["¦".join(V.esc(x) for x in l), "¦".join(V.esc(x) for x in rows)]) + "\n" for l, rows in res))
    print(len(res), "of", len(CASES))
