#!/usr/bin/env python3
"""Records what Neovim draws for a line with hidden text in each mode ('concealcursor'), as `crates/rim/src/editor/conceal.cases`.

Usage: python3 -I tools/conceal_oracle.py crates/rim/src/editor/conceal.cases
Like `tools/visual_oracle.py` (a fresh `nvim` in a pty, keys, F5 writes what the window shows) for Normal, Insert, Visual (`v`, `V`, Ctrl-V),
Select and the command line, with 'concealcursor' of every mode and window matches with the `Conceal` group. The test
`concealcursor_modes_draw_as_neovim_does` runs the same keys in rim. Needs `nvim` 0.12.7 (`NVIM=<path>`).
"""
import os, sys, random
from concurrent.futures import ThreadPoolExecutor

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import visual_oracle as V

V.SETUP = V.SETUP.replace("noremap <F5> <Cmd>call writefile(Win(), '{out}')<CR>", "noremap <F5> <Cmd>call writefile(Win(), '{out}')<CR>\nnoremap! <F5> <Cmd>call writefile(Win(), '{out}')<CR>")

PATS = ["alpha", "[aeiou]", "bb*", "gamma", "e[a-z]"]
CH = ["", "X", "·", "+"]
MODES = ["", "i", "v", "V", "\x16", ":", "R"]


def cases():
    rnd = random.Random(180)
    out = []
    for _ in range(80):
        opts = ["set cole=%d" % rnd.choice([1, 2, 3]), "set cocu=" + rnd.choice(["", "n", "i", "v", "c", "nv", "ni", "nvic", "vi"])]
        for _ in range(rnd.randint(1, 2)):
            opts.append("call matchadd('Conceal', '%s', 10, -1, {'conceal': '%s'})" % (rnd.choice(PATS), rnd.choice(CH)))
        if rnd.random() < 0.2:
            opts.append("set nowrap")
        if rnd.random() < 0.2:
            opts.append("set nu")
        words = ["alpha", "beta", "gamma", "delta", "epsilon", "zeta", "bb", "eagle"]
        lines = [" ".join(rnd.choice(words) for _ in range(rnd.randint(2, 7))) for _ in range(3)]
        keys = rnd.choice(["", "j", "l", "3l", "$"]) + rnd.choice(MODES) + rnd.choice(["", "l", "j", "3l", "jj"])
        if keys.endswith("R") or keys.startswith("R"):
            keys = "R"
        out.append({"o": opts, "l": lines, "k": keys})
    return out


if __name__ == "__main__":
    with ThreadPoolExecutor(6) as ex:
        res = [r for r in ex.map(V.job, cases()) if r]
    open(sys.argv[1], "w").write("".join("\t".join(["¦".join(V.esc(x) for x in r["o"]), "¦".join(V.esc(x) for x in r["l"]), V.esc(r["k"]), "¦".join(V.esc(x) for x in r["r"])]) + "\n" for r in res))
    print(len(res))
