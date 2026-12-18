#!/usr/bin/env python3
"""Records what Neovim draws for diff mode (`win_line`: `DiffAdd`, `DiffChange`, `DiffText`, `DiffTextAdd` over the lines and to the
end of the window, the filler lines of `DiffDelete` with the `diff` item of 'fillchars', the fold, sign and number columns left of them,
'cursorline', the search and Visual areas over the diff colors) as `crates/rim/src/editor/diffscreen.cases`.

Usage: python3 -I tools/diffscreen_oracle.py crates/rim/src/editor/diffscreen.cases
Each case is sourced in a fresh `nvim --embed` with a UI attached (`tools/nvim_ui.py`, 24x80) and rows 1 to 23 are recorded, as
`tools/float_oracle.py` does; the test `diff_draws_as_neovim_does` sources the same script in rim. Needs `nvim` 0.12.7 (`NVIM=<path>`).
"""
import os, sys
from concurrent.futures import ThreadPoolExecutor

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import float_oracle, visual_oracle as V

A = ["one", "two", "three", "four", "five", "six", "seven", "eight", "nine", "ten"]
B = ["one", "TWO", "three", "four", "inserted", "five", "seven", "eight", "nine changed here", "ten"]


def pair(a, b, *before):
    """Two windows side by side in diff mode: `a` right (the first buffer), `b` left (`:vnew`); `before` runs first."""
    return list(before) + [f"call setline(1, {a!r})", "diffthis", "vnew", f"call setline(1, {b!r})", "diffthis"]


CASES = [
    pair(A, B),
    pair(A, B) + ["wincmd l"],
    pair(A, B, "set diffopt+=inline:simple"),
    pair(A, B, "set diffopt+=inline:none"),
    pair(A, B, "set diffopt+=inline:word"),
    pair(A, B, "set diffopt-=filler"),
    pair(A, B, "set fillchars=diff:/"),
    pair(A, B, "set number"),
    pair(A, B, "set relativenumber"),
    pair(A, B, "set number", "set signcolumn=yes"),
    pair(A, B) + ["setlocal foldcolumn=0"],
    pair(A, B) + ["set cursorline", "normal! 2G"],
    pair(A, B) + ["set cursorline", "normal! 5G"],
    pair(A, B) + ["set cursorline", "normal! 9G"],
    pair(A, B) + ["hi CursorLine ctermfg=1 guifg=Red", "set cursorline", "normal! 9G"],
    pair(A, B) + ["set hlsearch", "let @/ = 'e'"],
    pair(A, B) + ["normal! 9Gwv$"],
    pair(A, B) + ["normal! 2GVj"],
    pair(A, B) + ["set list"],
    pair(A, B) + ["set list listchars=eol:$,tab:>-"],
    pair(A, B) + ["hi DiffAdd ctermbg=1 guibg=Red", "hi DiffChange ctermbg=2 guibg=Green", "hi DiffText ctermbg=3 guibg=Blue",
                  "hi DiffDelete ctermfg=4 guifg=Yellow", "hi DiffTextAdd ctermbg=5 guibg=Magenta"],
    pair(A, B) + ["hi DiffText cterm=underline gui=underline", "hi DiffAdd cterm=bold gui=bold"],
    pair(A, B) + ["normal! 4Gzt"],
    pair(A, B) + ["normal! 5Gzt"],
    pair(A, B) + ["wincmd l", "normal! 4Gzt"],
    pair(A, B) + ["normal! 4G", "execute \"normal! \\<C-E>\""],
    pair(["a", "b"], ["a", "x1", "x2", "x3", "b"]),
    pair(["a", "b"], ["a", "x1", "x2", "x3", "b"]) + ["wincmd l"],
    pair(["a", "b", "c"], ["c"]),
    pair(["first", "b"], ["b"]) + ["wincmd l"],
    pair(["x"] * 3, ["x"] * 3 + ["y", "z"]),
    pair(["\tTab\tx", "a b c"], ["\ttab\tx", "a  b c"]),
    pair(["日本語のテキスト", "abc"], ["日本語テキスト", "abd"]),
    pair(["a" * 60 + "b" * 30, "c"], ["a" * 60 + "B" * 30, "c"]),
    pair(["a" * 60 + "b" * 30, "c"], ["a" * 60 + "B" * 30, "c"]) + ["windo set wrap"],
    pair(["word one two", "x"], ["word ONE two", "x"], "set diffopt+=inline:word"),
    pair(["foo bar baz qux", "end"], ["foo baz qux", "end"]),
    pair(["foo bar", "end"], ["foo bar extra", "end"]),
    pair(["foo bar extra", "end"], ["foo bar", "end"]),
    pair(["abc", "def", "ghi"], ["xbc", "dzf", "ghy"], "set diffopt+=inline:char"),
    pair(["abc", "def"], ["abc", "def"]),
    pair(A, B, "set diffopt+=iwhite") + ["call setline(3, 'three  ')"],
    pair(A, B) + ["call setline(2, 'changed again')"],
    pair(A, B) + ["normal! 2Gdd"],
    pair(A, B) + ["2,3diffget"],
    pair(A, B) + ["wincmd l", "3new", "call setline(1, 'not in diff')"],
    pair(A, B) + ["windo setlocal nofoldenable"],
    pair(A, B) + ["set signcolumn=yes", "sign define S text=>> texthl=Error", "sign place 1 line=2 name=S"],
    pair(A, B) + ["let ns = nvim_create_namespace('t')", "call nvim_buf_set_extmark(0, ns, 1, 0, {'virt_text': [['vt', 'Comment']]})"],
    pair(A, B) + ["let ns = nvim_create_namespace('t')", "call nvim_buf_set_extmark(0, ns, 4, 0, {'virt_lines': [[['VL', 'Comment']]]})"],
    pair(A, B) + ["set colorcolumn=3"],
    pair(A, B) + ["set cursorcolumn", "normal! 9G3|"],
    pair(A, B) + ["hi Normal ctermbg=0", "hi DiffAdd ctermfg=2 ctermbg=NONE"],
    pair(A, B) + ["windo setlocal winhighlight=DiffAdd:Search"],
    pair(A, B, "set diffopt+=linematch:0"),
    pair(["a", "b", "c", "d"], ["a", "B", "C", "X", "Y", "d"], "set diffopt+=linematch:60"),
    pair(A, B) + ["windo setlocal nowrap", "windo normal! 9G$"],
    pair(A, B) + ["set showbreak=>>", "windo setlocal wrap", "vertical resize 15"],
    pair(A, B) + ["set breakindent", "windo setlocal wrap", "vertical resize 12"],
    # 'statuscolumn' on the filler rows (`draw_statuscol` with a negative `v:virtnum`).
    pair(A, B) + ["windo setlocal stc=%l\\ %r\\ %{v:virtnum}"],
    pair(A, B) + ["windo setlocal stc=%C%s%l\\  number signcolumn=yes"],
    pair(A, B) + ["windo setlocal stc=%l\\ %{v:virtnum} relativenumber", "normal! 4G"],
    pair(A, B) + ["windo setlocal stc=%l\\ %{v:virtnum} cursorline", "normal! 7G"],
    pair(A, B) + ["windo setlocal stc=%l\\ %{v:virtnum}", "call nvim_buf_set_extmark(0, nvim_create_namespace('t'), 3, 0, {'virt_lines': [[['VL3', 'Comment']]]})"],
    pair(A, B) + ["windo setlocal stc=%l\\ %{v:virtnum}", "call nvim_buf_set_extmark(0, nvim_create_namespace('t'), 5, 0, {'virt_lines': [[['VL5', 'Comment']]], 'virt_lines_above': v:true})"],
    pair(A, B) + ["windo setlocal stc=%l\\ %{v:virtnum}", "call nvim_buf_set_extmark(0, nvim_create_namespace('t'), 5, 0, {'virt_lines': [[['VL5', 'Comment']]], 'virt_lines_leftcol': v:true})"],
    pair(A, B) + ["windo setlocal stc=%l\\ %{v:virtnum}", "wincmd l", "call nvim_buf_set_extmark(0, nvim_create_namespace('t'), 9, 0, {'virt_lines': [[['VL9', 'Comment']]]})"],
    pair(A, B) + ["windo setlocal number", "sign define S text=>> numhl=Error", "sign place 1 line=4 name=S", "call nvim_buf_set_extmark(0, nvim_create_namespace('t'), 3, 0, {'virt_lines': [[['VL3', 'Comment']]]})"],
    pair(A, B) + ["windo setlocal number signcolumn=yes cursorline", "normal! 5G", "call nvim_buf_set_extmark(0, nvim_create_namespace('t'), 4, 0, {'virt_lines': [[['VL4', 'Comment']]], 'virt_lines_above': v:true})"],
    # Virtual lines and diff filler lines above the top line, part of them scrolled off (`w_topfill`): `win_line` draws the last
    # virtual lines first, then the filler lines.
    pair(A, B) + ["wincmd l", "call nvim_buf_set_extmark(0, nvim_create_namespace('t'), 4, 0, {'virt_lines': [[['VA', 'Comment']], [['VB', 'Comment']]], 'virt_lines_above': v:true})", "call winrestview({'lnum': 5, 'topline': 5, 'topfill': 1})"],
    pair(A, B) + ["wincmd l", "call nvim_buf_set_extmark(0, nvim_create_namespace('t'), 4, 0, {'virt_lines': [[['VA', 'Comment']], [['VB', 'Comment']]], 'virt_lines_above': v:true})", "call winrestview({'lnum': 5, 'topline': 5, 'topfill': 2})"],
    pair(A, B) + ["wincmd l", "call nvim_buf_set_extmark(0, nvim_create_namespace('t'), 4, 0, {'virt_lines': [[['VA', 'Comment']], [['VB', 'Comment']]], 'virt_lines_above': v:true})", "call winrestview({'lnum': 5, 'topline': 5, 'topfill': 3})"],
    pair(A, B) + ["wincmd l", "call nvim_buf_set_extmark(0, nvim_create_namespace('t'), 4, 0, {'virt_lines': [[['VA', 'Comment']], [['VB', 'Comment']]], 'virt_lines_above': v:true})", "call nvim_buf_set_extmark(0, nvim_create_namespace('t'), 3, 0, {'virt_lines': [[['VC', 'Comment']]]})", "call winrestview({'lnum': 5, 'topline': 5, 'topfill': 2})"],
    pair(A, B) + ["windo setlocal stc=%l\\ %{v:virtnum}", "wincmd l", "call nvim_buf_set_extmark(0, nvim_create_namespace('t'), 4, 0, {'virt_lines': [[['VA', 'Comment']], [['VB', 'Comment']]], 'virt_lines_above': v:true})", "call nvim_buf_set_extmark(0, nvim_create_namespace('t'), 3, 0, {'virt_lines': [[['VC', 'Comment']]]})", "call winrestview({'lnum': 5, 'topline': 5, 'topfill': 3})"],
    pair(A, B) + ["windo setlocal number", "wincmd l", "call nvim_buf_set_extmark(0, nvim_create_namespace('t'), 4, 0, {'virt_lines': [[['VA', 'Comment']], [['VB', 'Comment']]], 'virt_lines_above': v:true})", "call nvim_buf_set_extmark(0, nvim_create_namespace('t'), 3, 0, {'virt_lines': [[['VC', 'Comment']]]})", "call winrestview({'lnum': 5, 'topline': 5, 'topfill': 1})"],
]

if __name__ == "__main__":
    with ThreadPoolExecutor(6) as ex:
        res = [r for r in ex.map(float_oracle.job, CASES) if r]
    open(sys.argv[1], "w").write("".join("\t".join(["¦".join(V.esc(x) for x in l), "¦".join(V.esc(x) for x in rows)]) + "\n" for l, rows in res))
    print(len(res), "of", len(CASES))
