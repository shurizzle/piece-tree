#!/usr/bin/env python3
"""Records what Neovim shows while the menu of Insert completion is open with `popup` in 'completeopt' (the info of a match in a float next
to the menu), as `crates/rim/src/editor/popup.cases`.

Usage: python3 -I tools/popup_oracle.py crates/rim/src/editor/popup.cases
Each case sources a setup (a 'completefunc', 'completeopt', the items and their info, the layout) in a fresh `nvim --embed` with a UI
attached (`tools/nvim_ui.py`, 24x80), types the keys one at a time (`nvim_input()`, the screen idle after each) and records rows 1 to 23.
The test `popup_info_draws_as_neovim_does` does the same in rim. One case per line: the setup, the keys and the rows, separated by a Tab,
joined by `¦` and escaped as `tools/visual_oracle.py` does. Needs `nvim` 0.13.0 (`NVIM=<path>`).
"""
import os, random, sys, tempfile
from concurrent.futures import ThreadPoolExecutor

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import oracle_nvim
import nvim_ui, visual_oracle as V

NVIM = oracle_nvim.NVIM
SETUP = [
    "set nonu noru nosc shm+=I",
    "function! CF(findstart, base) abort",
    "  if a:findstart",
    "    let line = getline('.')",
    "    let start = col('.') - 1",
    "    while start > 0 && line[start - 1] =~ '[a-z]'",
    "      let start -= 1",
    "    endwhile",
    "    return start",
    "  endif",
    "  return filter(copy(g:items), {_, v -> v.word =~ '^' . a:base})",
    "endfunction",
    "set cfu=CF",
]
INFOS = ["'one line'", "\"two\\nlines\"", "\"a\\nb\\nc\\nd\\ne\"", "''", "\"1\\n2\\n3\\n4\\n5\\n6\\n7\\n8\\n9\\n10\\n11\\n12\\n13\\n14\"", "\"\\tTab\\nend\"",
         "'a very long line of information that goes on and on past the width of most screens and windows here'", "'日本語の情報'"]
COT = ["menu,popup", "menuone,popup", "menuone,popup", "menuone,popup,noselect", "menuone,noinsert,popup"]
LAYOUT = [[], [], [], ["split"], ["vsplit"], ["set pumwidth=40"], ["set nowrap"], ["set pumborder=single"], ["hi NormalFloat ctermbg=4"]]
LINE = ["'al'", "'al'", "repeat(' ', 30) . 'al'", "repeat(' ', 50) . 'al'", "repeat(' ', 70) . 'al'"]
AFTER = [[], [], ["<C-N>"], ["<C-P>"], ["<C-N>", "<C-N>"], ["<C-P>", "<C-P>"], ["<C-E>"], ["x"], ["<BS>"]]


def cases():
    rnd = random.Random(141)
    out = []
    for _ in range(150):
        items = []
        for w in rnd.sample(["alpha", "alps", "alpine", "altar", "also", "alto"], rnd.randint(1, 5)):
            d = "{'word': '%s'" % w
            if rnd.random() < 0.85:
                d += ", 'info': %s" % rnd.choice(INFOS)
            items.append(d + "}")
        setup = SETUP + ["set cot=" + rnd.choice(COT), "let g:items = [" + ", ".join(items) + "]"] + rnd.choice(LAYOUT)
        setup += ["call setline(1, ['first', %s])" % rnd.choice(LINE), "normal! G$"]
        keys = ["A", "<C-X>", "<C-U>"] + rnd.choice(AFTER) + rnd.choice(AFTER)
        out.append((setup, keys))
    return out


def run(case):
    setup, keys = case
    with tempfile.TemporaryDirectory() as d:
        d = os.path.realpath(d)
        path = os.path.join(d, "case.vim")
        open(path, "w").write("\n".join(setup) + "\n")
        return nvim_ui.screen(NVIM, path, cwd=d, keys=keys)[:23]


def job(case):
    a, b = run(case), run(case)
    return (case, a) if a == b else None


if __name__ == "__main__":
    cs = cases()
    with ThreadPoolExecutor(6) as ex:
        res = [r for r in ex.map(job, cs) if r]
    open(sys.argv[1], "w").write("".join("\t".join(["¦".join(V.esc(x) for x in s), "¦".join(V.esc(k) for k in keys), "¦".join(V.esc(x) for x in rows)]) + "\n" for (s, keys), rows in res))
    print(len(res), "of", len(cs))
