#!/usr/bin/env python3
"""Records what Neovim draws for 'colorcolumn' and 'cursorcolumn' (`win_line`: `ColorColumn` and `CursorColumn` under the colors of a
cell out of a match and of the Visual area, past the end of the line up to the rightmost column, on the rows of a wrapped line, after
'showbreak', on a closed fold, with 'list', inline virtual text, hidden text, 'nowrap' scrolled, 'rightleft', diff mode) and the
errors of a bad value as `crates/rim/src/editor/colcol.cases`.

Usage: python3 -I tools/colcol_oracle.py crates/rim/src/editor/colcol.cases
Each case is sourced in a fresh `nvim --embed` with a UI attached (`tools/nvim_ui.py`, 24x80) and rows 1 to 23 are recorded, as
`tools/float_oracle.py` does; the test `colorcolumn_draws_as_neovim_does` sources the same script in rim. Needs `nvim` 0.12.7
(`NVIM=<path>`).
"""
import json, os, sys
from concurrent.futures import ThreadPoolExecutor

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import float_oracle, visual_oracle as V

LONG = "a fairly long line of words that goes on past the end of the window and wraps onto the next row of it, then on again " \
       "to a third row"
T = ["short", LONG, "\tTab\there\tx", "日本語のテキストです", "", "x" * 30, "    indented " + "y" * 90, "end"]


def text(*before, lines=T):
    # (JSON is a Vim double-quoted string: `\t` is a Tab.)
    return list(before) + [f"call setline(1, {json.dumps(lines, ensure_ascii=False)})"]


CASES = [
    text("set cc=10"),
    text("set cc=1,5,20,79"),
    text("set cc=10 number"),
    text("set cc=10 relativenumber signcolumn=yes foldcolumn=2"),
    text("set tw=20 cc=+1,-2"),
    text("set tw=0 cc=+1,7"),
    text("set cc=0,10"),
    text("set cc=12,3,12,8"),
    text("set cc=100"),
    text("set cc=200"),
    text("set cc=80"),
    text("set cc=81"),
    text("set cuc") + ["normal! 2G15|"],
    text("set cuc cul") + ["normal! 2G15|"],
    text("set cuc") + ["normal! 2G95|"],
    text("set cuc") + ["normal! 5G"],
    text("set cuc") + ["normal! 3G3|"],
    text("set cuc") + ["normal! 4G3|"],
    text("set cuc cc=15") + ["normal! 1G15|"],
    text("set cuc cc=15") + ["normal! 2G15|"],
    text("set cuc") + ["normal! 2G200|"],
    text("set cuc nowrap") + ["normal! 2G100|"],
    text("set cc=30,90 nowrap") + ["normal! 2G60|zs"],
    text("set cc=30 nowrap") + ["normal! 7G40|zs"],
    text("set cc=85 showbreak=>>"),
    text("set cc=85 showbreak=>> cpo+=n number"),
    text("set cc=81,82,83 showbreak=>>"),
    text("set cc=79,80,81 cuc") + ["normal! 4G7|"],
    text("set cc=85 breakindent"),
    text("set cc=85 linebreak"),
    text("set cc=3 list listchars=tab:>-,eol:$"),
    text("set cc=5,14 list listchars=tab:>-,eol:$,trail:~"),
    text("set cc=3 hlsearch") + ["let @/ = 'o'"],
    text("set cc=4,6") + ["normal! 2G0v5l"],
    text("set cc=4,6") + ["normal! 2GVj"],
    text("set cc=4,6") + ["execute \"normal! 2G0\\<C-V>jl\""],
    text("set cc=4,6 cuc") + ["normal! 1G2|v"],
    text("hi ColorColumn ctermbg=1 guibg=Red", "hi CursorColumn ctermfg=2 cterm=bold guifg=Green gui=bold", "set cc=3 cuc") + ["normal! 2G6|"],
    text("hi ColorColumn ctermfg=3 guifg=Yellow", "set cc=2,3 cul") + ["normal! 2G"],
    text("hi CursorLine ctermfg=4 guifg=Blue", "set cc=2,3 cul") + ["normal! 2G"],
    text("set cc=10") + ["2,3fold"],
    text("set cc=10,70") + ["2,3fold", "set foldcolumn=1 number"],
    text("set cc=10") + ["call nvim_buf_set_extmark(0, nvim_create_namespace('t'), 1, 2, {'virt_text': [['INL', 'Comment']], 'virt_text_pos': 'inline'})"],
    text("set cc=10") + ["call nvim_buf_set_extmark(0, nvim_create_namespace('t'), 0, 0, {'virt_text': [['eol text', 'Comment']]})"],
    text("set cc=10") + ["call nvim_buf_set_extmark(0, nvim_create_namespace('t'), 0, 0, {'virt_text': [['over', 'Comment']], 'virt_text_pos': 'overlay'})"],
    text("set cc=10 conceallevel=2") + ["call nvim_buf_set_extmark(0, nvim_create_namespace('t'), 1, 2, {'end_col': 8, 'conceal': ''})"],
    text("set cc=10 conceallevel=1") + ["call nvim_buf_set_extmark(0, nvim_create_namespace('t'), 1, 2, {'end_col': 8, 'conceal': '#'})"],
    text("set cc=3,10 rightleft"),
    text("set cuc rightleft") + ["normal! 2G6|"],
    text("set cc=3") + ["setlocal winhighlight=ColorColumn:Search"],
    text("set cuc") + ["setlocal winhighlight=CursorColumn:Search", "normal! 2G6|"],
    text("set cc=3") + ["vsplit", "setlocal cc=5"],
    text("set cuc") + ["vsplit", "normal! 2G6|", "wincmd l", "normal! 3G2|"],
    text("set cc=5") + ["try | set cc=a | catch | call setline(9, v:exception . ' ' . &cc) | endtry"],
    text("set cc=5") + ["try | set cc=5, | catch | call setline(9, v:exception . ' ' . &cc) | endtry"],
    text("set cc=5") + ["try | set cc=+ | catch | call setline(9, v:exception . ' ' . &cc) | endtry"],
    text("set cc=5") + ["try | set cc=5;6 | catch | call setline(9, v:exception . ' ' . &cc) | endtry"],
    text("set cc=5") + ["setlocal tw=3 cc=+1", "new", "setlocal cc=+1"],
    text("set cc=5") + ["set cc&"],
    text("set cc=5") + ["call setline(9, &cc . &cuc . &l:cc . &g:cc)"],
    text("set cc=+2 cuc") + ["setlocal tw=10", "call setline(9, &cc)", "normal! 2G4|"],
    text("set cc=4") + ["call setline(9, 'more')", "normal! Gzt"],
    text("set cc=6 cuc", lines=["ábc日x", "èf", "\x01\x02ctrl"]) + ["normal! 1G3|"],
    text("set cc=3") + ["diffthis", "vnew", "call setline(1, ['short', 'other'])", "diffthis"],
]

if __name__ == "__main__":
    with ThreadPoolExecutor(6) as ex:
        res = [r for r in ex.map(float_oracle.job, CASES) if r]
    open(sys.argv[1], "w").write("".join("\t".join(["¦".join(V.esc(x) for x in l), "¦".join(V.esc(x) for x in rows)]) + "\n" for l, rows in res))
    print(len(res), "of", len(CASES))
