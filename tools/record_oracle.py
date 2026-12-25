#!/usr/bin/env python3
"""Records what Neovim shows in the message area when a recording ends (`do_record` of `register.c`: `msg("", 0)` after
`RecordingLeave` with 'cmdheight' above 0, `showmode()` with 0), as `crates/rim/src/editor/record.cases`.

Usage: python3 -I tools/record_oracle.py crates/rim/src/editor/record.cases
Each case is sourced in a fresh `nvim --embed` with a UI attached (`tools/nvim_ui.py`, 24x80), its `"key` lines typed after it, and all
24 rows are recorded (the format of `tools/float_oracle.py`); the test `recording_end_draws_as_neovim_does` replays them in rim.
Needs `nvim` 0.13.0 (`NVIM=<path>`).
"""
import os, sys, tempfile
from concurrent.futures import ThreadPoolExecutor

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import oracle_nvim, nvim_ui, visual_oracle as V

TEXT = ["call setline(1, ['alpha', 'beta', 'gamma'])"]
LEAVE = "autocmd RecordingLeave * echo 'left ' .. v:event.regname"
LEAVE2 = "autocmd RecordingLeave * echo \"one\\ntwo\""
ENTER = "autocmd RecordingEnter * echo 'entered'"

CASES = []
for ch in ["", "set cmdheight=0", "set cmdheight=2"]:
    for sm in ["", "set noshowmode"]:
        for au in [[], [LEAVE], [LEAVE2], [ENTER]]:
            pre = TEXT + [l for l in [ch, sm] if l] + au
            CASES.append(pre + ['"key qaxq'])
            CASES.append(pre + ['"key :echo "hi"<CR>qaxq'])
            CASES.append(pre + ["normal! qa", '"key xq'])
            CASES.append(pre + ["normal! qaxq"])
            CASES.append(pre + ['"key qaxq:<Esc>'])
            CASES.append(pre + ['"key qaixy<Esc>q'])


def run(lines):
    actions = [("key", l[len('"key '):]) for l in lines if l.startswith('"key ')]
    with tempfile.TemporaryDirectory() as d:
        d = os.path.realpath(d)
        path = os.path.join(d, "case.vim")
        open(path, "w").write("\n".join(lines) + "\n")
        return nvim_ui.screen(oracle_nvim.NVIM, path, cwd=d, actions=actions)


def job(lines):
    # Twice: a case is kept when both agree.
    a, b = run(lines), run(lines)
    if any("NVIM v" in r for r in a):
        return None
    return (lines, a) if a == b else None


if __name__ == "__main__":
    with ThreadPoolExecutor(6) as ex:
        res = [r for r in ex.map(job, CASES) if r]
    open(sys.argv[1], "w").write("".join("\t".join(["¦".join(V.esc(x) for x in l), "¦".join(V.esc(x) for x in rows)]) + "\n" for l, rows in res))
    print(len(res), "of", len(CASES))
