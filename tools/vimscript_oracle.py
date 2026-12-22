#!/usr/bin/env python3
"""Records what Neovim prints for the Vimscript cases of rim, as golden files.

Usage: python3 -I tools/vimscript_oracle.py [case.vim ...]
Default: every crates/rim/src/editor/script/cases/*.vim.

A case file holds scripts separated by lines that are exactly `"---`. In a file named `*.typed.vim`
each line of a script is typed at the `:` prompt (`feedkeys()`), one after the other (a line that starts with a backslash is typed on the same `feedkeys()` after the one before, without `:`, for the lines of a here document), in a fresh
Neovim: what `do_cmdline` does for a typed line differs from a sourced one. Each script runs in a fresh
`nvim --headless -u NONE -i NONE -n`; what it prints (`:echo`, `:echomsg`, errors) is captured with
`:redir` and written, in the same order and with the same separator, to `<name>.golden`. The first
line of the golden file names the Neovim version. A case Neovim does not end within 30 s is recorded as
`<hang: Neovim did not end within 30 s>`. `cargo test` reads the golden files and never
needs Neovim. Run this again only when the cases change or to review a Neovim upgrade.
"""
from concurrent.futures import ThreadPoolExecutor
import os
import pathlib
import re
import subprocess
import sys
import tempfile

ROOT = pathlib.Path(__file__).resolve().parent.parent
CASES = ROOT / "crates/rim/src/editor/script/cases"
SEP = '"---'
ORACLE = "NVIM v0.13.0"
# The outcome of a case Neovim never ends (killed after TIMEOUT seconds): a Neovim bug, listed in `NEOVIM_BUGS` of golden.rs.
TIMEOUT = 30
HANG = f"<hang: Neovim did not end within {TIMEOUT} s>"


def split_cases(text):
    out, cur = [], []
    for line in text.split("\n"):
        if line == SEP:
            out.append("\n".join(cur))
            cur = []
        else:
            cur.append(line)
    out.append("\n".join(cur))
    return out


def normalize(out):
    # A script run by `-c` has the command line at the root of its error stack; a typed `:source` has not.
    out = out.replace("Error in command line..script ", "Error in ")
    # A typed line has no file: the command line of `-c` is the root of its stack.
    out = out.replace("Error in command line:\n", "")
    # The name of where an uncaught exception was thrown is a stack of its own: it has the command line too.
    out = out.replace("..command line..script ", "..")
    # `v:throwpoint` and the like name the stack with it too.
    out = out.replace("command line..script ", "")
    # Likewise the function a typed line called.
    out = out.replace("Error in command line..function ", "Error in function ")
    # The script of a case was sourced from the command line: that is where `continuing in` goes after it ('verbose' 2), a typed `:source` has none.
    out = out.replace("\ncontinuing in command line", "")
    # Paths of the temporary file.
    return out


# Corpora whose case file has a fixed path, the one rim's harness gives it too (`FIXED_CASE_PATH` of golden.rs): their cases
# match patterns against the name of the script, which must not depend on a random temporary directory.
FIXED_CASE_PATH = {"testing"}


def case_file(d, corpus, i):
    if corpus in FIXED_CASE_PATH:
        c = pathlib.Path("/tmp").resolve() / "rim-case" / corpus / str(i)
        c.mkdir(parents=True, exist_ok=True)
        return c / "case.vim"
    return d / "case.vim"


def run_case(nvim, script, typed=False, splices=False, corpus="", i=0):
    with tempfile.TemporaryDirectory() as d:
        d = pathlib.Path(d).resolve()
        case = case_file(d, corpus, i)
        if splices:
            # `on_bytes` is what the folds of Neovim hear of an edit: a case prints the splices that follow its `"attach` line.
            attach = "lua _G.sp = {} vim.api.nvim_buf_attach(0, false, {on_bytes = function(_, _, _, sr, sc, sb, orow, oc, ob, nr, nc, nb) table.insert(_G.sp, table.concat({sr, sc, sb, orow, oc, ob, nr, nc, nb}, ' ')) end})"
            script = script.replace('"attach', attach)
        case.write_text(script + "\n")
        # One `-c` per command: an error aborts the rest of a command line, and `silent!` would
        # change how errors are reported (their source is repeated every time).
        if typed:
            # A line typed at the prompt; the error of one does not stop the next.
            # A line that starts with a backslash goes on the line before (the lines of a here document, typed without `:`).
            groups = []
            # A first line `"keytyped` makes the keys count as typed (`KeyTyped`), as at a real prompt: `:function` then
            # checks the name before it asks for the body. Without it they come from `feedkeys()` alone.
            flags = "xt" if script.startswith('"keytyped\n') else "x"
            for l in script.split("\n"):
                if l.startswith("\\") and groups:
                    groups[-1].append(l[1:])
                elif l.strip():
                    groups.append([l])
            body = ["call feedkeys(':' . '{}' . \"\\r\", '{}')".format("' . \"\\r\" . '".join(x.replace("'", "''") for x in g), flags) for g in groups]
        else:
            body = ["source {c}".format(c=case)]
        cmds = [
            # A file, not a variable: `redir => g:out` would be a global of the script.
            "redir! > {o}".format(o=d / "out.txt"),
            *body,
            *(["lua if #_G.sp > 0 then vim.cmd('echo ' .. vim.json.encode(table.concat(_G.sp, '\\n'))) end"] if splices else []),
            "redir END",
            "qa!",
        ]
        args = [nvim, "--headless", "-u", "NONE", "-i", "NONE", "-n"]
        for c in cmds:
            args += ["-c", c]
        try:
            subprocess.run(args, check=True, capture_output=True, timeout=TIMEOUT, cwd=d)
        except subprocess.TimeoutExpired:
            return HANG
        out = (d / "out.txt").read_bytes().decode(errors="replace")  # not read_text: it turns \r into \n
        return normalize(out.replace(str(case), "{file}"))


def main():
    # `NVIM=<path>` names the build (the oracle is the 0.13.0 the corpora are recorded from).
    nvim = os.environ.get("NVIM", "nvim")
    version = subprocess.run([nvim, "--version"], check=True, capture_output=True, text=True).stdout.splitlines()[0]
    if version != ORACLE:
        sys.exit(f"{nvim} is {version!r}, not {ORACLE!r}: set NVIM=<path> (and VIMRUNTIME=<runtime>) to a 0.13.0 build")
    files = [pathlib.Path(a) for a in sys.argv[1:]] or sorted(CASES.glob("*.vim"))
    for f in files:
        typed = f.name.endswith(".typed.vim")
        scripts = split_cases(f.read_bytes().decode())
        if f.name.startswith("foldts"):
            # rim's 'foldmethod' `syntax` is the tree-sitter folds of Neovim, which are an `expr` fold.
            # Its tree is parsed and its levels updated from the event loop: `sleep 40m` waits for that (rim runs the same callbacks in `:sleep`).
            scripts = [x.replace("fdm=syntax", "fdm=expr foldexpr=v:lua.vim.treesitter.foldexpr()") for x in scripts]
        if f.name.startswith(("tsconceal", "tshl", "tsinject")):
            # The query of cases/<name>.scm replaces the highlights of the Lua grammar, and the highlighter is started (rim does it for a filetype).
            scm = (f.parent / (f.name.split(".")[0] + ".scm")).resolve()
            # (`_ts_force_sync_parsing`: the parse of Neovim 0.12 has a time budget, and with a process on each core a case could be drawn
            # before its tree, with no highlight at all; rim parses before it draws.)
            pre = "let g:_ts_force_sync_parsing = v:true\n" + "lua vim.treesitter.query.set('lua', 'highlights', table.concat(vim.fn.readfile('%s'), '\\n'))\n" % scm
            # (`tsinject` gives it an injections query too, cases/<name>.injections.scm.)
            inj = scm.with_suffix(".injections.scm")
            if inj.exists():
                pre += "lua vim.treesitter.query.set('lua', 'injections', table.concat(vim.fn.readfile('%s'), '\\n'))\n" % inj
            scripts = [pre + x.replace("set ft=lua", "set ft=lua | lua vim.treesitter.start()") for x in scripts]
        # Each case runs in its own directory and Neovim process: all the cores work.
        with ThreadPoolExecutor(max_workers=os.cpu_count() or 1) as pool:
            corpus = f.name[: -len(".vim")]
            outs = list(pool.map(lambda a: run_case(nvim, a[1], typed, f.name.startswith("splices"), corpus, a[0]), enumerate(scripts)))
        (f.parent / (f.name[: -len(".vim")] + ".golden")).write_text(f"{version}\n" + f"\n{SEP}\n".join(outs))
        print(f"{f.name}: {len(outs)} cases")


if __name__ == "__main__":
    main()
