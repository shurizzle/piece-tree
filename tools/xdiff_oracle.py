#!/usr/bin/env python3
"""Record what Neovim's xdiff gives for random pairs of texts: `vim.diff()` with `result_type =
'indices'` is `xdl_diff` with a `hunk_func` and no context, as `diff_file_internal` calls it.

    python3 -I tools/xdiff_oracle.py crates/rim/src/editor/xdiff.cases [seed]

`NVIM=<path>` names the build (0.13.0). A case is a line of tab-separated fields: the xdiff flags,
the alphabet of lines (hex, comma-separated), the lines of `a` and `b` as letters of the alphabet
(the char `chr(0x30 + i)` is line `i`; a trailing `.` drops the last newline), and the hunks as
`start_a,count_a,start_b,count_b` joined by `;`, or `ERR` when `xdl_diff` fails.
Replayed by `xdiff::tests::hunks_are_neovims`."""

import os, random, subprocess, sys, tempfile
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import oracle_nvim

NEED_MINIMAL, IWHITEALL, IWHITE, IWHITEEOL, ICR, IBLANK = 1, 2, 4, 8, 16, 128
PATIENCE, HISTOGRAM, INDENT = 1 << 14, 1 << 15, 1 << 23

# Lines that the whitespace flags, the blank line flag and the indent heuristic tell apart.
POOL = ["a", "b", "c", "", "  a", "\ta", "a  ", "a\r", " ", "\t", "x y", "x  y", "x\ty", " x y ", "}", "{", "  if x {",
        "    y", "\t\tz", "  }", "fn f() {", "    return", "\r", "a \r", "é", "  é", "end", " " * 210 + "deep"]

LUA = r"""
local function hex(s) return (s:gsub('..', function(h) return string.char(tonumber(h, 16)) end)) end
local function text(alpha, idx)
  local noeol = idx:sub(-1) == '.'
  if noeol then idx = idx:sub(1, -2) end
  local t = {}
  for _, c in ipairs(vim.fn.str2list(idx)) do
    t[#t + 1] = alpha[c - 48 + 1] .. '\n'
  end
  local s = table.concat(t)
  if noeol and #s > 0 then s = s:sub(1, -2) end
  return s
end
local out = {}
for line in io.lines(_G.arg[1]) do
  local f = vim.split(line, '\t', { plain = true })
  local flags = tonumber(f[1])
  local alpha = {}
  for _, h in ipairs(vim.split(f[2], ',', { plain = true })) do alpha[#alpha + 1] = hex(h) end
  local band = bit.band
  local opts = { result_type = 'indices',
    algorithm = band(flags, 0x4000) ~= 0 and 'patience' or band(flags, 0x8000) ~= 0 and 'histogram'
      or band(flags, 1) ~= 0 and 'minimal' or 'myers',
    ignore_whitespace = band(flags, 2) ~= 0, ignore_whitespace_change = band(flags, 4) ~= 0,
    ignore_whitespace_change_at_eol = band(flags, 8) ~= 0, ignore_cr_at_eol = band(flags, 16) ~= 0,
    ignore_blank_lines = band(flags, 128) ~= 0, indent_heuristic = band(flags, 0x800000) ~= 0 }
  local ok, r = pcall(vim.diff, text(alpha, f[3]), text(alpha, f[4]), opts)
  if not ok then
    out[#out + 1] = 'ERR'
  else
    local h = {}
    -- `lua_pushhunk` adds 1 to the start of a side with lines; `hunk_func` gets it without.
    for _, x in ipairs(r) do
      h[#h + 1] = table.concat({ x[2] > 0 and x[1] - 1 or x[1], x[2], x[4] > 0 and x[3] - 1 or x[3], x[4] }, ',')
    end
    out[#out + 1] = table.concat(h, ';')
  end
end
io.stdout:write(table.concat(out, '\n'), '\n')
"""


def djb2(s):
    ha = 5381
    for c in s:
        c = c - 256 if c >= 128 else c
        ha = ((ha + (ha << 5)) & (2**64 - 1)) ^ (c & (2**64 - 1))
    return ha


def hashlong(v, b):
    return ((v + (v >> b)) & (2**64 - 1)) & ((1 << b) - 1)


def flags_of(rng):
    f = rng.choice([0, 0, NEED_MINIMAL, PATIENCE, HISTOGRAM])
    for bit in (IWHITEALL, IWHITE, IWHITEEOL, ICR, IBLANK, INDENT):
        if rng.random() < 0.3:
            f |= bit
    return f


def edit(rng, a, n, kinds):
    b = list(a)
    for _ in range(rng.randint(0, n)):
        op = rng.random()
        i = rng.randint(0, len(b))
        if op < 0.35 and b:
            del b[min(i, len(b) - 1):min(i, len(b) - 1) + rng.randint(1, 4)]
        elif op < 0.7:
            b[i:i] = [rng.randrange(kinds) for _ in range(rng.randint(1, 4))]
        elif b:
            j = min(i, len(b) - 1)
            b[j] = rng.randrange(kinds)
    return b


def case(rng, size, kinds_max):
    kinds = rng.randint(1, kinds_max)
    alpha = rng.sample(POOL, min(kinds, len(POOL)))
    kinds = len(alpha)
    a = [rng.randrange(kinds) for _ in range(rng.randint(0, size))]
    b = edit(rng, a, max(2, size // 3), kinds) if rng.random() < 0.8 else [rng.randrange(kinds) for _ in range(rng.randint(0, size))]
    return alpha, a, b


def enc(idx, noeol):
    return "".join(chr(0x30 + i) for i in idx) + ("." if noeol else "")


def colliding():
    """65 different lines in one bucket of the histogram index: `scanA` gives up."""
    n = 70
    bits = 7  # hashbits(70)
    buckets = {}
    i = 0
    while True:
        s = "l%d" % i
        i += 1
        k = hashlong(djb2(s.encode()), bits)
        buckets.setdefault(k, []).append(s)
        if len(buckets[k]) == 65:
            break
    lines = buckets[k] + ["p%d" % j for j in range(n - 65)]
    return lines


def main():
    out = sys.argv[1]
    rng = random.Random(int(sys.argv[2]) if len(sys.argv) > 2 else 1)
    rows = []
    for _ in range(3000):
        alpha, a, b = case(rng, 14, 8)
        rows.append((flags_of(rng), alpha, enc(a, rng.random() < 0.2), enc(b, rng.random() < 0.2)))
    for _ in range(400):
        alpha, a, b = case(rng, 80, 27)
        rows.append((flags_of(rng), alpha, enc(a, rng.random() < 0.1), enc(b, rng.random() < 0.1)))
    # Big ones: the heuristics of `xdl_split` (cost above 256, snakes of 20) and its cut at
    # `mxcost`, the histogram chains of lines met more than 64 times and its fall back to Myers.
    for kinds in (2, 3, 6, 27, 27, 27):
        for f in (0, HISTOGRAM, PATIENCE, INDENT, IWHITE | HISTOGRAM):
            alpha = rng.sample(POOL, kinds)
            a = [rng.randrange(kinds) for _ in range(rng.randint(1500, 2500))]
            b = edit(rng, a, 600, kinds)
            rows.append((f, alpha, enc(a, False), enc(b, False)))
    # Blocks moved around among 300 lines: long snakes and a cost above 256, where `xdl_split`
    # takes a diagonal that went far, or cuts at `mxcost`.
    # `mxcost` passes 256 only from about 33000 lines a side (`bogosqrt(ndiags)`): the heuristics.
    for f, n, kinds in ((0, 3000, 300), (0, 3000, 300), (0, 3000, 300), (INDENT, 3000, 300), (PATIENCE, 3000, 300),
                        (HISTOGRAM, 3000, 300), (IWHITE, 3000, 300), (0, 36000, 2000), (NEED_MINIMAL, 6000, 300)):
        alpha = ["l%d" % i for i in range(kinds)]
        a = [rng.randrange(kinds) for _ in range(n)]
        blocks = []
        i = 0
        while i < len(a):
            n = rng.randint(15, 60)
            blocks.append(a[i:i + n])
            i += n
        for _ in range(len(blocks) // 3):
            j, k = rng.randrange(len(blocks)), rng.randrange(len(blocks))
            blocks[j], blocks[k] = blocks[k], blocks[j]
        b = [x for bl in blocks for x in bl]
        b = edit(rng, b, 40, kinds)
        rows.append((f, alpha, enc(a, False), enc(b, False)))
    # Runs of more than 20 blank lines and deep indents around a group the indent heuristic slides.
    for _ in range(60):
        alpha = ["", "x", "  y", "    z", " " * 210 + "deep", "}"]
        a = []
        for _ in range(rng.randint(3, 8)):
            a += [rng.randrange(6)] * rng.choice([1, 2, 22, 25]) if rng.random() < 0.5 else [rng.randrange(6)]
        b = edit(rng, a, 4, 6)
        rows.append((INDENT | rng.choice([0, PATIENCE, HISTOGRAM, IBLANK]), alpha, enc(a, False), enc(b, False)))
    alpha = colliding()
    a = list(range(len(alpha)))
    for f in (HISTOGRAM, 0):
        rows.append((f, alpha, enc(a, False), enc(a[::-1], False)))
    with tempfile.TemporaryDirectory() as d:
        inp = os.path.join(d, "in.tsv")
        lua = os.path.join(d, "run.lua")
        with open(lua, "w") as f:
            f.write(LUA)
        lines = []
        for flags, alpha, ea, eb in rows:
            lines.append("%d\t%s\t%s\t%s" % (flags, ",".join(s.encode().hex() for s in alpha), ea, eb))
        with open(inp, "w") as f:
            f.write("\n".join(lines) + "\n")
        res = subprocess.run([oracle_nvim.NVIM, "--clean", "--headless", "-l", lua, inp], capture_output=True, text=True, check=True)
        got = res.stdout.split("\n")[:len(lines)]
        assert len(got) == len(lines), res.stderr
    with open(out, "w") as f:
        for l, g in zip(lines, got):
            f.write("%s\t%s\n" % (l, g))


if __name__ == "__main__":
    main()
