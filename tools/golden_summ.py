"""Lists the shortest failing sequences of a golden corpus.

    RIM_GOLDEN_SHOW=1 cargo test -p rim <name>_cases > out.txt 2>&1
    python3 -I tools/golden_summ.py out.txt [N]

Prints one tuple per failing case, shortest first: (commands before the first differing echo, case, setup, those commands, Neovim line, rim line).
Needs the corpus to echo one line per command after a `redraw`.
"""
import re
import sys

text = open(sys.argv[1]).read()
limit = int(sys.argv[2]) if len(sys.argv) > 2 else 20
rows = []
for m in re.finditer(r'case (\d+):\n(.*?)--- neovim:\n(.*?)--- rim:\n(.*?)(?=\ncase |\nnote:)', text, re.S):
    cmds = [l[16:-1] if l.startswith('execute') else l for l in m.group(2).split('\n') if l and not l.startswith('echo')]
    nv, rm = m.group(3).strip().split('\n'), m.group(4).strip().split('\n')
    k = next((k for k, (a, b) in enumerate(zip(nv, rm)) if a != b), None)
    idx = [i for i, c in enumerate(cmds) if c == 'redraw']
    after = cmds[idx[0] + 1:] if idx else cmds
    rows.append((len(after[:k]) if k is not None else 0, m.group(1), cmds[:idx[0]] if idx else [], after[:k] if k is not None else [], nv[k] if k is not None else None, rm[k] if k is not None else None))
rows.sort(key=lambda r: r[0])
for r in rows[:limit]:
    print(repr(r))
