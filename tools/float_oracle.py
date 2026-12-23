#!/usr/bin/env python3
"""Records what Neovim shows for the cases of the corpus `float` that read the screen, as `crates/rim/src/editor/float.cases`.

Usage: python3 -I tools/float_oracle.py crates/rim/src/editor/float.cases
Each case (`screens()` of `tools/float_cases.py`: a case up to where it reads the screen) is sourced in a fresh `nvim --embed` with a UI
attached (`tools/nvim_ui.py`, 24x80), and the rows its grid has once it is idle are recorded: what a terminal shows, the floats composed over
the windows. (`screenstring()` reads the grid under a cell instead: a wide char a float cuts is the char there, a blank on the screen.)
The test `floats_draw_as_neovim_does` sources the same script in rim. One case per line: the script and rows 1 to 23, separated by a
Tab, the lines and rows joined by `¦` and escaped as `tools/visual_oracle.py` does. Needs `nvim` 0.13.0 (`NVIM=<path>`).
"""
import os, sys, tempfile
from concurrent.futures import ThreadPoolExecutor

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import oracle_nvim
import float_cases, nvim_ui, visual_oracle as V

NVIM = oracle_nvim.NVIM


def run(lines):
    # `"mouse {button} {action} {modifier} {row} {col}` lines are mouse events and `"key {keys}` lines are keys typed through
    # `nvim_input()`, sent after the script in the order they appear (`-` is no modifier).
    actions = []
    for l in lines:
        if l.startswith('"mouse '):
            _, b, a, m, r, c = l.split()
            actions.append(("mouse", b, a, "" if m == "-" else m, int(r), int(c)))
        elif l.startswith('"key '):
            actions.append(("key", l[len('"key '):]))
    with tempfile.TemporaryDirectory() as d:
        d = os.path.realpath(d)
        path = os.path.join(d, "case.vim")
        open(path, "w").write("\n".join(lines) + "\n")
        return nvim_ui.screen(NVIM, path, cwd=d, actions=actions)[:23]


def job(lines):
    # Twice: a case is kept when both agree (a slow machine can be caught before the screen is idle).
    a, b = run(lines), run(lines)
    # A script Neovim aborts on (an assertion of its debug build) leaves the intro screen: not a recording.
    if any("NVIM v" in r for r in a):
        return None
    return (lines, a) if a == b else None


if __name__ == "__main__":
    cases = float_cases.screens()
    with ThreadPoolExecutor(6) as ex:
        res = [r for r in ex.map(job, cases) if r]
    open(sys.argv[1], "w").write("".join("\t".join(["¦".join(V.esc(x) for x in l), "¦".join(V.esc(x) for x in rows)]) + "\n" for l, rows in res))
    print(len(res), "of", len(cases))
