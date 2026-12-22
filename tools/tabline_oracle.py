#!/usr/bin/env python3
"""Records what Neovim shows on the tab pages line (`draw_tabline`: the labels, the window count, `+`, the `X`, 'tabline' with its
groups and `%T`/`%X`, 'showtabline', 'winhighlight' of the windows the labels are for) as `crates/rim/src/editor/tabline.cases`.

Usage: python3 -I tools/tabline_oracle.py crates/rim/src/editor/tabline.cases
Each case is sourced in a fresh `nvim --embed` with a UI attached (`tools/nvim_ui.py`, 24x80) and rows 1 to 23 are recorded, as
`tools/float_oracle.py` does; the test `tabline_draws_as_neovim_does` sources the same script in rim. Needs `nvim` 0.13.0 (`NVIM=<path>`).
"""
import os, sys
from concurrent.futures import ThreadPoolExecutor

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import float_oracle, visual_oracle as V

LONG = "/tmp/" + "/".join(["directory%d" % i for i in range(6)]) + "/a_file_with_a_long_name.txt"

CASES = [
    ["set showtabline=2", "file one"],
    ["tabnew"],
    ["file one", "tabnew two"],
    ["file one", "tabnew two", "tabnew three", "tabprevious"],
    ["file one", "split two", "tabnew three", "vsplit four", "split five"],
    ["file one", "call setline(1, 'x')", "tabnew two"],
    ["file one", "call setline(1, 'x')", "split", "tabnew two"],
    ["tabnew " + LONG],
    ["tabnew " + LONG, "tabnew " + LONG, "tabnew " + LONG],
    ["for i in range(12) | exe 'tabnew name' . i | endfor"],
    ["file first", "for i in range(30) | exe 'tabnew n' . i | endfor", "tabfirst"],
    ["for i in range(30) | exe 'tabnew n' . i | endfor", "5tabnext"],
    ["file one", "tabnew two", "hi TabLineSel ctermfg=1 ctermbg=2", "hi TabLine ctermfg=3", "hi TabLineFill ctermbg=4"],
    ["file one", "tabnew two", "split", "hi Title ctermfg=5 cterm=underline"],
    ["file one", "tabnew two", "hi Custom ctermfg=6", "setlocal winhighlight=TabLineSel:Custom"],
    ["file one", "hi Custom ctermfg=6", "setlocal winhighlight=TabLine:Custom", "tabnew two"],
    ["file one", "tabnew two", "set tabline=%1T[one]%2T[two]%T%=%X[close]%X"],
    ["file one", "tabnew two", "set tabline=%#Search#left%*%=right"],
    ["file one", "tabnew two", "set tabline=%!'tl'.tabpagenr()"],
    ["set showtabline=2", "file one", "set tabline=%f\\ %m"],
    ["file one", "tabnew two", "set tabline=%{%bogus(%}"],
    ["file one", "tabnew two", "set showtabline=0"],
    ["set showtabline=2", 'exe "file x\\x01y"'],
    ["file one", "tabnew two", "call nvim_open_win(bufnr(), 0, {'relative': 'editor', 'row': 0, 'col': 5, 'width': 10, 'height': 2})"],
    ["file one", "tabnew two", "call nvim_open_win(bufnr(), 0, {'relative': 'editor', 'row': 3, 'col': 5, 'width': 10, 'height': 2, 'focusable': 0})", "split"],
    ["set columns=20", "file one", "tabnew two", "tabnew three"],
    ["set columns=12", "file one", "tabnew two", "split", "tabnew three"],
    # the mouse on the line (`"mouse` lines: `nvim_input_mouse()` after the script; 'mouse' is not looked at: a UI of the API gets its
    # events, the TUI is what leaves them out)
    ["file one", "tabnew two", "tabnew three", '"mouse left press - 0 2', '"mouse left release - 0 2'],
    ["file one", "tabnew two", "tabnew three", '"mouse left press - 0 8', '"mouse left release - 0 8'],
    ["file one", "tabnew two", "tabnew three", '"mouse left press - 0 40', '"mouse left release - 0 40'],
    ["file one", "tabnew two", "tabnew three", '"mouse left press - 0 79', '"mouse left release - 0 79'],
    ["file one", "tabnew two", "tabnew three", '"mouse middle press - 0 2', '"mouse middle release - 0 2'],
    ["file one", "tabnew two", "tabnew three", '"mouse middle press - 0 15', '"mouse middle release - 0 15'],
    ["file one", "tabnew two", "tabnew three", '"mouse right press - 0 2', '"mouse right release - 0 2'],
    ["file one", "tabnew two", "tabnew three", '"mouse left press C 0 2', '"mouse left release C 0 2'],
    ["file one", "tabnew two", "tabnew three", '"mouse left press S 0 2', '"mouse left release S 0 2'],
    ["file one", "tabnew two", "tabnew three", '"mouse left press - 0 2', '"mouse left release - 0 2', '"mouse left press - 0 2', '"mouse left release - 0 2'],
    ["file one", "tabnew two", "tabnew three", '"mouse left press - 0 40', '"mouse left release - 0 40', '"mouse left press - 0 40', '"mouse left release - 0 40'],
    ["file one", "tabnew two", "tabnew three", '"mouse left press - 0 13', '"mouse left drag - 0 2', '"mouse left release - 0 2'],
    ["file one", "tabnew two", "tabnew three", "tabfirst", '"mouse left press - 0 2', '"mouse left drag - 0 9', '"mouse left drag - 0 50', '"mouse left release - 0 50'],
    ["file one", "tabnew two", "tabnew three", "tabfirst", '"mouse left press - 0 2', '"mouse left drag - 0 9', '"mouse left drag - 5 9', '"mouse left release - 5 9'],
    ["file one", "tabnew two", "normal! v", '"mouse left press - 0 2', '"mouse left release - 0 2'],
    ["file one", "call setline(1, 'x')", "set hidden", "tabnew two", '"mouse left press - 0 79', '"mouse left release - 0 79', "echo 1"],
    ["function F(n, c, b, m)", "let &tabline = '%1@F@' . join([a:n, a:c, a:b, a:m], ',') . '%X'", "endfunction", "set tabline=%7@F@click%X", "file one",
     '"mouse left press - 0 2', '"mouse left release - 0 2'],
    ["function F(n, c, b, m)", "let &tabline = '%1@F@' . join([a:n, a:c, a:b, a:m], ',') . '%X'", "endfunction", "set tabline=%7@F@click%X", "file one",
     '"mouse right press S 0 2', '"mouse right release S 0 2'],
    ["function F(n, c, b, m)", "let &tabline = '%1@F@' . join([a:n, a:c, a:b, a:m], ',') . '%X'", "endfunction", "set tabline=%7@F@click%X", "file one",
     '"mouse left press - 0 2', '"mouse left release - 0 2', '"mouse left press - 0 2', '"mouse left release - 0 2'],
    ["file one", "tabnew two", "set tabline=%1T[one]%2T[two]%T%=%X[close]%X", '"mouse left press - 0 2', '"mouse left release - 0 2'],
    ["file one", "tabnew two", "set tabline=%1T[one]%2T[two]%T%=%X[close]%X", '"mouse left press - 0 76', '"mouse left release - 0 76'],
    ["file one", "tabnew two", "set tabline=%1T[one]%2T[two]%T%=%X[close]%X", '"mouse left press - 0 40', '"mouse left release - 0 40'],
]

if __name__ == "__main__":
    with ThreadPoolExecutor(6) as ex:
        res = [r for r in ex.map(float_oracle.job, CASES) if r]
    open(sys.argv[1], "w").write("".join("\t".join(["¦".join(V.esc(x) for x in l), "¦".join(V.esc(x) for x in rows)]) + "\n" for l, rows in res))
    print(len(res), "of", len(CASES))
