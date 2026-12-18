#!/usr/bin/env python3
"""Records what Neovim draws for 'colorcolumn', 'cursorcolumn', 'cursorline' and 'cursorlineopt' (`win_line`: `ColorColumn` and `CursorColumn` under the colors of a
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


# The quickfix window: `QuickFixLine` on the current entry, and a `CursorLine` with a foreground combined over it (`win_line`).
QF = ["cgetexpr ['a.txt:1:one', 'a.txt:2:two', 'a.txt:3:three', 'b.txt:4:four']", "copen", "call setqflist([], 'a', {'idx': 2})"]
# ... and a location list window of the same entries with the cursor on its current one: the screen has `CursorLine` alone, `QuickFixLine`
# alone and the two together.
LL = ["wincmd p", "lgetexpr ['a.txt:1:one', 'a.txt:2:two', 'a.txt:3:three']", "lopen", "call setloclist(0, [], 'a', {'idx': 2})", "set cul", "normal! 2G"]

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
    # A `CursorLine` with a foreground is the line attribute, under a window match (`hl_combine_attr(line_attr, search_attr)`); one without is
    # under the match too, as a low-priority one: a match of a group with the colors expected shows the same attribute when they are right.
    ["hi CursorLine ctermfg=4 ctermbg=7 cterm=bold guifg=Blue guibg=Gray gui=bold", "hi Ref ctermfg=4 ctermbg=7 cterm=bold guifg=Blue guibg=Gray gui=bold",
     "hi Kw ctermfg=1 guifg=Red", "call setline(1, ['abc def', 'REF'])", "call matchadd('Kw', 'abc')", "call matchadd('Ref', 'REF')", "set cul"],
    ["hi CursorLine ctermbg=7 guibg=Gray", "hi Ref ctermfg=1 ctermbg=7 guifg=Red guibg=Gray", "hi Ref2 ctermbg=7 guibg=Gray",
     "hi Kw ctermfg=1 guifg=Red", "call setline(1, ['abc def', 'REF', 'REF2'])", "call matchadd('Kw', 'abc')", "call matchadd('Ref', 'REF\\>')", "call matchadd('Ref2', 'REF2')", "set cul"],
    ["hi CursorLine ctermfg=4 ctermbg=7 guifg=Blue guibg=Gray", "hi Ref ctermfg=4 ctermbg=7 guifg=Blue guibg=Gray", "hi Kw ctermfg=1 ctermbg=3 guifg=Red guibg=Yellow",
     "call setline(1, ['abc def', 'REF'])", "call matchadd('Kw', 'abc')", "call matchadd('Ref', 'REF')", "set cul"],
    # An extmark's `hl_group` is under the line attribute, a window match over it (`Ref`, `Ref2`: the colors expected).
    ["hi CursorLine ctermfg=4 ctermbg=7 guifg=Blue guibg=Gray", "hi Ref ctermfg=4 ctermbg=7 guifg=Blue guibg=Gray", "hi Kw ctermfg=1 ctermbg=3 guifg=Red guibg=Yellow",
     "call setline(1, ['abc def', 'REF'])", "call nvim_buf_set_extmark(0, nvim_create_namespace('t'), 0, 0, #{end_col: 3, hl_group: 'Kw'})", "call matchadd('Ref', 'REF')", "set cul"],
    ["hi LH ctermfg=4 ctermbg=7 guifg=Blue guibg=Gray", "hi Ref ctermfg=4 ctermbg=7 guifg=Blue guibg=Gray", "hi Kw ctermfg=1 ctermbg=3 guifg=Red guibg=Yellow",
     "hi M ctermfg=1 guifg=Red", "hi Ref2 ctermfg=1 ctermbg=7 guifg=Red guibg=Gray", "sign define S linehl=LH",
     "call setline(1, ['abc def', 'REF', 'REF2'])", "call nvim_buf_set_extmark(0, nvim_create_namespace('t'), 0, 0, #{end_col: 3, hl_group: 'Kw'})",
     "call matchadd('M', 'def')", "call matchadd('Ref', 'REF\\>')", "call matchadd('Ref2', 'REF2')", "sign place 1 line=1 name=S buffer=1", "normal! 2G"],
    # A `CursorLine` with a foreground is over the colors of the text and under a match on them.
    ["hi CursorLine ctermfg=4 ctermbg=7 guifg=Blue guibg=Gray", "hi Kw ctermfg=1 ctermbg=3 guifg=Red guibg=Yellow", "hi M ctermfg=2 guifg=Green",
     "hi Ref ctermfg=2 ctermbg=7 guifg=Green guibg=Gray", "call setline(1, ['abc def', 'REF'])",
     "call nvim_buf_set_extmark(0, nvim_create_namespace('t'), 0, 0, #{end_col: 3, hl_group: 'Kw'})", "call matchadd('M', 'abc')", "call matchadd('Ref', 'REF')", "set cul"],
    # The Visual area over a line attribute, and over the search and a window match under it.
    ["hi LH ctermfg=4 ctermbg=7 guifg=Blue guibg=Gray", "hi Visual ctermfg=NONE ctermbg=5 cterm=NONE guifg=NONE guibg=Purple gui=NONE",
     "hi Search ctermfg=1 ctermbg=NONE cterm=bold guifg=Red guibg=NONE gui=bold", "hi M ctermfg=2 cterm=underline guifg=Green gui=underline",
     "hi Ref ctermfg=4 ctermbg=5 guifg=Blue guibg=Purple", "hi Ref2 ctermfg=4 ctermbg=5 cterm=bold guifg=Blue guibg=Purple gui=bold",
     "hi Ref3 ctermfg=4 ctermbg=5 cterm=underline guifg=Blue guibg=Purple gui=underline", "sign define S linehl=LH", "set hls nocul",
     "call setline(1, ['abc def ghi', 'REF', 'REF2', 'REF3'])", "let @/ = 'def'", "call matchadd('M', 'ghi')", "call matchadd('Ref', 'REF\\>')",
     "call matchadd('Ref2', 'REF2')", "call matchadd('Ref3', 'REF3')", "sign place 1 line=1 name=S buffer=1",
     '"mouse left press - 0 0', '"mouse left drag - 0 12', '"mouse left release - 0 12'],
    ["hi QuickFixLine ctermfg=4 ctermbg=7 guifg=Blue guibg=Gray", "hi Visual ctermfg=NONE ctermbg=5 cterm=NONE guifg=NONE guibg=Purple gui=NONE",
     "hi Ref ctermfg=4 ctermbg=5 guifg=Blue guibg=Purple", "call setline(1, ['REF'])", "call matchadd('Ref', 'REF')",
     "cgetexpr ['x:1:a', 'x:2:b']", "copen", '"mouse left press - 12 0', '"mouse left drag - 12 4', '"mouse left release - 12 4'],
    # 'winhighlight' gives the cursor line another group: the line attribute under a match all the same.
    ["hi X ctermfg=4 ctermbg=7 guifg=Blue guibg=Gray", "hi M ctermfg=2 guifg=Green", "hi Kw ctermfg=1 ctermbg=3 guifg=Red guibg=Yellow",
     "hi Ref ctermfg=2 ctermbg=7 guifg=Green guibg=Gray", "hi Ref2 ctermfg=4 ctermbg=7 guifg=Blue guibg=Gray", "call setline(1, ['abc def ghi', 'REF', 'REF2'])",
     "call nvim_buf_set_extmark(0, nvim_create_namespace('t'), 0, 8, #{end_col: 11, hl_group: 'Kw'})", "call matchadd('M', 'abc')",
     "call matchadd('Ref', 'REF\\>')", "call matchadd('Ref2', 'REF2')", "setlocal winhl=CursorLine:X cul"],
    ["hi LH ctermfg=4 ctermbg=7 guifg=Blue guibg=Gray", "hi M ctermfg=1 guifg=Red", "hi Ref ctermfg=1 ctermbg=7 guifg=Red guibg=Gray", "sign define S linehl=LH", "set hls",
     "call setline(1, ['abc def', 'REF'])", "let @/ = 'abc'", "hi Search ctermfg=1 guifg=Red ctermbg=NONE guibg=NONE", "call matchadd('Ref', 'REF')", "sign place 1 line=1 name=S buffer=1", "normal! 2G"],
    # 'cursorlineopt': the text, the number, sign and fold columns, the screen row of the cursor on a wrapped line.
    text("set cul culopt=number nu") + ["normal! 2G"],
    text("set cul culopt=line nu") + ["normal! 2G"],
    text("set cul culopt=line nu signcolumn=yes foldcolumn=2") + ["normal! 2G"],
    text("set cul culopt=number nu signcolumn=yes foldcolumn=2") + ["normal! 2G"],
    text("set cul culopt=screenline nu") + ["normal! 2G"],
    text("set cul culopt=screenline nu") + ["normal! 2G90|"],
    text("set cul culopt=screenline nu") + ["normal! 2G$"],
    text("set cul culopt=screenline,number nu rnu") + ["normal! 2G90|"],
    text("set cul culopt=both nu rnu") + ["normal! 2G90|"],
    text("set cul culopt=screenline nonu") + ["normal! 7G$"],
    text("set cul culopt=screenline nu showbreak=>>") + ["normal! 2G90|"],
    text("set cul culopt=screenline nu breakindent") + ["normal! 7G$"],
    text("set cul culopt=screenline nu linebreak") + ["normal! 2G90|"],
    text("set cul culopt=screenline nu cpo+=n") + ["normal! 2G90|"],
    text("set cul culopt=screenline nu cc=5,100") + ["normal! 2G90|"],
    text("set cul culopt=screenline nu cuc") + ["normal! 2G90|"],
    text("set cul culopt=screenline nowrap") + ["normal! 2G90|"],
    text("set cul nowrap") + ["normal! 2G90|"],
    text("set nowrap") + ["normal! 2G90|"],
    text("set cul culopt=screenline nu") + ["normal! 2G90|", "2,3fold"],
    text("set cul nu") + ["normal! 2G90|", "2,3fold"],
    text("set nu") + ["normal! 2G90|", "2,3fold", "normal! j"],
    text("set nu") + ["normal! 2G90|", "2,3fold", "normal! jk"],
    text("set nu") + ["2,3fold", "normal! 2G"],
    text("set nu") + ["normal! 2G90|", "2,3fold", "redraw", "normal! zo"],
    text("set nu") + ["normal! 2G90|", "1,3fold", "normal! zo", "2,3fold"],
    text("hi CursorLine ctermfg=4 guifg=Blue", "set cul culopt=screenline nu") + ["normal! 2G90|"],
    text("set cul culopt=screenline nu", "let &stc = '%l %r '") + ["normal! 2G90|"],
    text("set cul culopt=line nu", "let &stc = '%l %r '") + ["normal! 2G90|"],
    text("set cul culopt=number,screenline", "split") + ["normal! 2G90|", "wincmd j", "normal! 2G"],
    QF + ["hi CursorLine ctermfg=4 cterm=bold guifg=Blue gui=bold", "hi QuickFixLine ctermfg=1 ctermbg=3 cterm=underline guifg=Red guibg=Yellow gui=underline", "set cul culopt=screenline"] + LL,
    QF + ["hi CursorLine ctermfg=4 cterm=bold guifg=Blue gui=bold", "set cul culopt=screenline"] + LL,
    QF + ["set cul", "normal! 2G"],
    QF + ["set cul", "normal! 3G"],
    QF + ["hi CursorLine ctermfg=4 guifg=Blue", "set cul", "normal! 2G"],
    QF + ["hi CursorLine ctermfg=4 guifg=Blue", "set cul", "normal! 3G"],
    QF + ["hi CursorLine ctermfg=4 cterm=bold guifg=Blue gui=bold", "hi QuickFixLine ctermfg=1 ctermbg=3 cterm=underline guifg=Red guibg=Yellow gui=underline", "set cul", "normal! 2G"],
    QF + ["hi CursorLine ctermfg=4 ctermbg=7 guifg=Blue guibg=Gray", "hi QuickFixLine ctermbg=3 guibg=Yellow", "set cul", "normal! 2G"],
    QF + ["hi CursorLine ctermfg=4 ctermbg=7 guifg=Blue guibg=Gray", "hi QuickFixLine ctermbg=3 guibg=Yellow", "set cul", "wincmd p"],
    QF + ["hi CursorLine ctermfg=4 cterm=bold guifg=Blue gui=bold", "hi QuickFixLine ctermfg=1 ctermbg=3 cterm=underline guifg=Red guibg=Yellow gui=underline", "set cul", "normal! 1G"] + LL,
    QF + ["hi CursorLine ctermfg=4 ctermbg=7 guifg=Blue guibg=Gray", "hi QuickFixLine ctermbg=3 guibg=Yellow", "set cul", "normal! 1G"] + LL,
    QF + ["hi CursorLine ctermbg=7 guibg=Gray", "hi QuickFixLine ctermfg=1 ctermbg=3 guifg=Red guibg=Yellow", "set cul", "normal! 1G"] + LL,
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
