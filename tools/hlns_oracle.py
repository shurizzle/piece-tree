#!/usr/bin/env python3
"""Records what Neovim draws with highlight namespaces (`nvim_set_hl()` in a namespace, `nvim_win_set_hl_ns()`, `nvim_set_hl_ns()`,
`nvim_set_hl_ns_fast()`, 'winhighlight'): `win_check_ns_hl`, `hl_check_ns`, `syn_ns_id2attr`, `syn_ns_get_final_id`, `ns_get_hl`
over the text of a window (tree-sitter captures, matches, extmarks, Visual, Search, the columns), its status line, window bar and border, the
messages, the tab line and the menu, as `crates/rim/src/editor/hlns.cases`.

Usage: python3 -I tools/hlns_oracle.py crates/rim/src/editor/hlns.cases
Each case is sourced in a fresh `nvim --embed` with a UI attached (`tools/nvim_ui.py`, 24x80) and rows 1 to 23 are recorded, as
`tools/float_oracle.py` does; the test `hl_namespaces_draw_as_neovim_does` sources the same script in rim. Needs `nvim` 0.13.0
(`NVIM=<path>`).
"""
import os, sys
from concurrent.futures import ThreadPoolExecutor

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import float_oracle, visual_oracle as V

TEXT = ["call setline(1, ['alpha beta', 'gamma delta', 'epsilon zeta', 'eta theta', 'iota kappa'])", "set nonu noru nosc",
        "hi Foo ctermfg=1 guifg=Red", "hi Bar ctermfg=2 ctermbg=4 guifg=Green guibg=Blue", "call matchadd('Foo', 'beta')",
        "let ns = nvim_create_namespace('t')"]

def hl(group, spec):
    return "call nvim_set_hl(ns, '%s', %s)" % (group, spec)

RED = "{'fg': '#ff00ff', 'ctermfg': 5}"
BLUE = "{'bg': '#00ffff', 'ctermbg': 6}"
WIN = "call nvim_win_set_hl_ns(0, ns)"
GLOBAL = "call nvim_set_hl_ns(ns)"
FLOAT = "let w = nvim_open_win(0, %s, {'relative': 'editor', 'row': 2, 'col': 10, 'height': 4, 'width': 30%s})"

CASES = [
    # syntax groups
    TEXT + [hl("Foo", RED), WIN],
    TEXT + [hl("Foo", RED), GLOBAL],
    TEXT + [hl("Foo", RED), WIN, "split"],
    TEXT + [hl("Foo", RED), "split", WIN],
    TEXT + [hl("Foo", RED), "vsplit", WIN, "wincmd l"],
    TEXT + [hl("Foo", RED), GLOBAL, "split", "call nvim_win_set_hl_ns(0, 0)"],
    TEXT + [hl("Foo", "{}"), WIN],
    TEXT + [hl("Foo", "{'link': 'Bar'}"), WIN],
    TEXT + [hl("Foo", "{'link': 'Baz'}"), hl("Baz", BLUE), WIN],
    TEXT + ["hi link Qux Foo", "call matchadd('Qux', 'delta')", hl("Foo", RED), WIN],
    TEXT + ["hi link Qux Foo", "call matchadd('Qux', 'delta')", hl("Qux", "{'link': 'Bar'}"), WIN],
    TEXT + [hl("Foo", "{'fg': '#ff00ff', 'ctermfg': 5, 'default': v:true}"), WIN],
    TEXT + ["hi clear Foo", hl("Foo", "{'fg': '#ff00ff', 'ctermfg': 5, 'default': v:true}"), WIN],
    TEXT + [hl("Foo", RED), WIN, "call nvim_set_hl(ns, 'Foo', {'link': 'Bar'})"],
    TEXT + [hl("Foo", RED), WIN, "hi Foo ctermfg=3 guifg=Yellow"],
    # tree-sitter captures
    ['"tshl', "set nonu noru nosc ft=lua", "call setline(1, ['local x = \"str\" -- note', 'return x'])", "let ns = nvim_create_namespace('t')", hl("@string", RED), WIN],
    ['"tshl', "set nonu noru nosc ft=lua", "call setline(1, ['local x = \"str\" -- note', 'return x'])", "let ns = nvim_create_namespace('t')", hl("@comment", "{'link': 'Search'}"), hl("@keyword", BLUE), GLOBAL],
    ['"tshl', "set nonu noru nosc ft=lua", "call setline(1, ['local x = \"str\" -- note', 'return x'])", "let ns = nvim_create_namespace('t')", hl("String", RED), WIN],
    # 'winhighlight' of any group
    TEXT + ["setlocal winhl=Foo:Bar"],
    TEXT + ["setlocal winhl=Foo:Bar", "split"],
    TEXT + ["setlocal winhl=Foo:Bar", "vsplit", "setlocal winhl="],
    TEXT + ["setlocal winhl=Foo:Bar", "split", "wincmd j"],
    TEXT + ["set winhl=Bar:Foo", "call matchadd('Bar', 'gamma')"],
    # matches, extmarks, search, Visual
    TEXT + ["call matchadd('Bar', 'zeta')", hl("Bar", RED), WIN],
    TEXT + ["call nvim_buf_set_extmark(0, ns, 3, 0, {'end_col': 3, 'hl_group': 'Bar'})", hl("Bar", RED), WIN],
    TEXT + ["call nvim_buf_set_extmark(0, ns, 3, 0, {'virt_text': [['virt', 'Bar']]})", hl("Bar", RED), WIN],
    TEXT + ["set hls", "let @/ = 'eta'", hl("Search", RED), WIN],
    TEXT + ["set hls", "let @/ = 'eta'", hl("Search", "{'link': 'Bar'}"), WIN],
    TEXT + [hl("Visual", RED), WIN, '"key vj'],
    TEXT + [hl("Visual", RED), GLOBAL, "split", '"key vj'],
    # columns
    TEXT + ["set nu cul", hl("LineNr", RED), hl("CursorLineNr", BLUE), WIN],
    TEXT + ["set nu", hl("LineNr", "{'link': 'Bar'}"), WIN],
    TEXT + ["set nu", hl("LineNr", "{'link': 'Foo'}"), hl("Foo", BLUE), WIN],
    TEXT + ["set scl=yes", hl("SignColumn", RED), WIN],
    TEXT + ["sign define S text=>> texthl=Bar", "sign place 1 line=2 name=S", hl("Bar", RED), WIN],
    TEXT + ["set fdc=2", "2,3fold", hl("FoldColumn", RED), hl("Folded", BLUE), WIN],
    TEXT + ["set cc=5 cuc", hl("ColorColumn", RED), hl("CursorColumn", BLUE), WIN],
    TEXT + ["set cul", hl("CursorLine", BLUE), WIN],
    TEXT + ["set list lcs=eol:$", hl("NonText", RED), WIN],
    TEXT + ["call setline(6, '(a)')", "6", "normal! f(", hl("MatchParen", RED), WIN],
    # status line, window bar
    TEXT + ["set ls=2", hl("StatusLine", RED), WIN],
    TEXT + ["split", hl("StatusLine", RED), hl("StatusLineNC", BLUE), WIN],
    TEXT + ["split", hl("StatusLine", RED), hl("StatusLineNC", BLUE), "wincmd j", WIN],
    TEXT + ["set ls=2 stl=%#Foo#abc%#Bar#def", hl("Foo", BLUE), WIN],
    TEXT + ["set winbar=%#Foo#abc%*def", hl("Foo", BLUE), hl("WinBar", RED), WIN],
    TEXT + ["set ls=2 stl=%1*abc%*def", "hi User1 ctermfg=3 guifg=Yellow", hl("User1", BLUE), WIN],
    TEXT + ["vsplit", hl("WinSeparator", RED), WIN],
    TEXT + ["vsplit", hl("WinSeparator", RED), GLOBAL],
    # floats
    TEXT + [FLOAT % ("0", ""), hl("NormalFloat", RED), "call nvim_win_set_hl_ns(w, ns)"],
    TEXT + [FLOAT % ("0", ", 'border': 'single'"), hl("FloatBorder", RED), "call nvim_win_set_hl_ns(w, ns)"],
    TEXT + [FLOAT % ("0", ", 'border': 'single', 'title': [['T', 'Foo']]"), hl("Foo", BLUE), "call nvim_win_set_hl_ns(w, ns)"],
    TEXT + [FLOAT % ("0", ""), hl("Foo", BLUE), "call nvim_win_set_hl_ns(w, ns)"],
    TEXT + [FLOAT % ("0", ""), hl("Foo", BLUE), GLOBAL],
    TEXT + [FLOAT % ("0", ""), "call setwinvar(w, '&winhl', 'Foo:Bar')"],
    # messages (on the first of two command-line rows), tab line, menu: the global namespace, the menu the one of the current window
    TEXT + ["set ch=2", hl("Foo", BLUE), GLOBAL, "echohl Foo | echo 'message' | echohl None"],
    TEXT + ["set ch=2", hl("Foo", BLUE), WIN, "echohl Foo | echo 'message' | echohl None"],
    TEXT + ["set ch=2", hl("ErrorMsg", BLUE), GLOBAL, "call nvim_echo([['err', 'ErrorMsg']], 0, {})"],
    TEXT + ["set ch=2", hl("ModeMsg", RED), GLOBAL, "set smd", '"key i'],
    TEXT + ["set ch=2", hl("ModeMsg", RED), WIN, "set smd", '"key i'],
    TEXT + [hl("TabLine", RED), hl("TabLineSel", BLUE), hl("TabLineFill", RED), GLOBAL, "tabnew"],
    TEXT + [hl("TabLine", RED), hl("TabLineSel", BLUE), WIN, "tabnew"],
    TEXT + [hl("Pmenu", RED), hl("PmenuSel", BLUE), WIN, "normal! Go", '"key ia\x0e'],
    TEXT + [hl("Pmenu", RED), hl("PmenuSel", BLUE), GLOBAL, "normal! Go", '"key ia\x0e'],
    TEXT + [hl("Pmenu", RED), "split", WIN, "wincmd j", "normal! Go", '"key ia\x0e'],
    TEXT + ["set ch=2", hl("MsgArea", BLUE), GLOBAL, "echo 'message'"],
    TEXT + ["set ch=2", hl("MsgArea", BLUE), WIN, "echo 'message'"],
    # the fast namespace: every element until a screen clear
    TEXT + [hl("Foo", RED), hl("LineNr", BLUE), "set nu", "call nvim_set_hl_ns_fast(ns)"],
    TEXT + [hl("Foo", RED), "call nvim_set_hl_ns_fast(ns)", "mode"],
    TEXT + [hl("Foo", RED), "call nvim_set_hl_ns_fast(ns)", "split", "call nvim_win_set_hl_ns(0, 0)"],
    # the namespace of a split window
    TEXT + ["let ns2 = nvim_create_namespace('u')", "call nvim_set_hl(ns2, 'Foo', {'link': 'Bar'})", "setlocal winhl=Foo:Search", "split", "call nvim_win_set_hl_ns(0, ns2)", "wincmd j"],
    # a Visual block in the other window of the buffer (`win_update`: `getvcols` there, `$` to `MAXCOL` or the longest line)
    TEXT + [hl("Visual", RED), GLOBAL, "split", '"key l\x16jjl'],
    TEXT + ["split", '"key w\x16jj$'],
    TEXT + ["set ve=block", "split", '"key w\x16jj$'],
]

SCM = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "crates", "rim", "src", "editor", "script", "cases", "tshl.scm")


def job(lines):
    # A `"tshl` case runs the Lua grammar with the query of `cases/tshl.scm` (rim's test gives it the same one), started as
    # `tools/vimscript_oracle.py` starts it for the corpus `tshl`.
    if '"tshl' not in lines:
        return float_oracle.job(lines)
    pre = ["let g:_ts_force_sync_parsing = v:true",
           "lua vim.treesitter.query.set('lua', 'highlights', table.concat(vim.fn.readfile('%s'), '\\n'))" % os.path.realpath(SCM)]
    nv = pre + [l.replace("ft=lua", "ft=lua | lua vim.treesitter.start()") for l in lines]
    r = float_oracle.job(nv)
    return r and (lines, r[1])


if __name__ == "__main__":
    with ThreadPoolExecutor(6) as ex:
        res = [r for r in ex.map(job, CASES) if r]
    open(sys.argv[1], "w").write("".join("\t".join(["¦".join(V.esc(x) for x in l), "¦".join(V.esc(x) for x in rows)]) + "\n" for l, rows in res))
    print(len(res), "of", len(CASES))
