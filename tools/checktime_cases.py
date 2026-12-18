#!/usr/bin/env python3
"""Writes the corpus `checktime`: the timestamps of the files of the buffers (`buf_check_timestamp`, `check_timestamps`,
`buf_reload`): `:checktime`, 'autoread', the events `FileChangedShell` and `FileChangedShellPost` with `v:fcs_reason` and
`v:fcs_choice`, the warnings `W11`, `W12`, `W13`, `W16`, `E211`, the checks of `:buffer`, `:edit` and `:diffupdate!`. Without a UI
the dialogs of Neovim answer their default button (`do_dialog`); the question of `:write` over a changed file (`check_mtime`,
`ask_yesno`) waits for a key, so it is not here (`tests.rs` has it).

Usage: python3 -I tools/checktime_cases.py > crates/rim/src/editor/script/cases/checktime.vim, then record it with
`tools/vimscript_oracle.py`. Every case runs in a directory of its own (`CWD_CORPORA`).
"""


def t(n, f="fa"):
    # A time of its own for each change: two writes in the same second could have the same timestamp.
    return "call system('touch -t 2020010100%02d %s')" % (n, f)


def put(lines, n, f="fa"):
    return ["call writefile(%r, '%s')" % (lines, f), t(n, f)]


# The events a reload gives, and the two of the check.
LOG = ["let g:log = []",
       "for e in ['BufReadPre', 'BufReadPost', 'BufUnload', 'BufEnter', 'BufWinEnter', 'FileType', 'BufRead'] | "
       "exe 'au' e '* call add(g:log, [' . string(e) . ', expand(\"<afile>:t\")])' | endfor",
       "au FileChangedShellPost * call add(g:log, ['FileChangedShellPost', expand('<afile>:t')])"]
FCS = "au FileChangedShell * call add(g:log, ['FileChangedShell', expand('<afile>:t'), v:fcs_reason, v:fcs_choice])"
START = put(["a", "b", "c", "d", "e"], 0) + ["edit fa"]
STATE = ("echo bufname() getline(1, '$') &modified line('.') col('.') &ro &ff get(g:, 'log', []) v:warningmsg"
         " map(getbufinfo(), {_, b -> [fnamemodify(b.name, ':t'), b.changed, b.loaded, b.hidden]})")
CHANGE = put(["x", "y", "z"], 1)
NOAR = "set noautoread"


def choice(c):
    return "au FileChangedShell * call add(g:log, ['FileChangedShell', v:fcs_reason]) | let v:fcs_choice = %r" % c


CASES = [
    # the option, global-local
    ["echo &ar &l:ar &g:ar", "setlocal noar", "echo &ar &l:ar &g:ar", "set ar?", "setlocal ar?", "setlocal ar<", "echo &ar &l:ar",
     "setglobal noar", "echo &ar &l:ar", "set ar&", "echo &ar &l:ar"],
    # 'autoread': a buffer without changes is read again
    LOG + START + CHANGE + ["let g:log = []", "checktime"],
    LOG + START + ["normal! 4G$"] + CHANGE + ["let g:log = []", "checktime"],
    LOG + START + CHANGE + ["checktime", "undo"],
    LOG + START + CHANGE + ["checktime", "undo", "redo"],
    LOG + START + CHANGE + ["set undoreload=0", "checktime", "undo"],
    LOG + START + CHANGE + ["checktime", "checktime"],
    LOG + START + CHANGE + ["setlocal noautoread", "checktime"],
    LOG + START + CHANGE + ["setglobal noautoread", "setlocal autoread", "checktime"],
    LOG + START + CHANGE + ["split", "normal! 5G", "wincmd w", "checktime", "echo line('.', win_getid(1)) line('.', win_getid(2))"],
    # a change of the buffer: `W12`, whatever 'autoread' says
    LOG + START + ["call setline(1, 'changed')"] + CHANGE + ["checktime"],
    LOG + START + ["call setline(1, 'changed')"] + CHANGE + [NOAR, "checktime"],
    # without 'autoread': `W11`, once
    LOG + START + CHANGE + [NOAR, "checktime"],
    LOG + START + CHANGE + [NOAR, "checktime", "checktime"],
    LOG + START + CHANGE + [NOAR, "checktime"] + put(["p"], 2) + ["checktime"],
    # only the time: nothing, but `FileChangedShellPost`
    LOG + START + [t(5), NOAR, "checktime"],
    LOG + START + [t(5), "checktime"],
    # only the mode: `W16`, or a reload with 'autoread'
    LOG + START + ["call setfperm('fa', 'r--------')", NOAR, "checktime"],
    LOG + START + ["call setfperm('fa', 'r--------')", "checktime"],
    LOG + START + ["call setfperm('fa', 'r--------')", "call setline(1, 'changed')", "checktime"],
    # deleted: `E211` once; the file back
    LOG + START + ["call delete('fa')", "checktime"],
    LOG + START + ["call delete('fa')", "checktime", "checktime"],
    LOG + START + ["call delete('fa')", "checktime"] + put(["back"], 3) + ["checktime"],
    LOG + START + ["call delete('fa')", "checktime"] + put(["back"], 3) + [NOAR, "checktime"],
    LOG + START + ["call delete('fa')", "call setline(1, 'changed')", "checktime"],
    # a new file that appears: `W13`
    LOG + ["edit nw"] + put(["n"], 4, "nw") + ["checktime"],
    LOG + ["edit nw"] + put(["n"], 4, "nw") + ["checktime", "checktime"],
    LOG + ["edit nw"] + put(["n"], 4, "nw") + ["checktime"] + put(["m"], 5, "nw") + ["checktime"],
    LOG + ["edit nw", "w"] + put(["n"], 4, "nw") + ["checktime"],
    # FileChangedShell: no warning; `v:fcs_choice`
    LOG + [FCS] + START + CHANGE + ["checktime"],
    LOG + [FCS] + START + CHANGE + [NOAR, "checktime"],
    LOG + [FCS] + START + ["call setline(1, 'changed')"] + CHANGE + ["checktime"],
    LOG + [FCS] + START + ["call setfperm('fa', 'r--------')", NOAR, "checktime"],
    LOG + [FCS] + START + [t(6), NOAR, "checktime"],
    LOG + [FCS] + START + ["call delete('fa')", "checktime", "checktime"],
    LOG + [choice("reload")] + START + CHANGE + [NOAR, "checktime"],
    LOG + [choice("reload")] + START + ["call setline(1, 'changed')"] + CHANGE + ["checktime"],
    LOG + [choice("reload")] + START + ["call delete('fa')", "checktime"],
    LOG + [choice("edit")] + START + CHANGE + [NOAR, "checktime"],
    LOG + [choice("edit")] + START + ["setlocal ff=dos"] + CHANGE + [NOAR, "checktime"],
    LOG + [choice("reload")] + START + ["setlocal ff=dos"] + CHANGE + [NOAR, "checktime"],
    LOG + [choice("ask")] + START + CHANGE + [NOAR, "checktime"],
    LOG + [choice("ask")] + START + ["call delete('fa')", "checktime"],
    LOG + [choice("other")] + START + CHANGE + [NOAR, "checktime"],
    LOG + ["au FileChangedShell * bwipe!"] + START + CHANGE + ["checktime"],
    LOG + ["au FileChangedShell * call setline(1, 'in au')"] + START + CHANGE + ["checktime"],
    LOG + ["au FileChangedShell * checktime"] + START + CHANGE + ["checktime"],
    LOG + ["au FileChangedShellPost * call add(g:log, getline(1, '$'))"] + START + CHANGE + ["checktime"],
    # the buffers checked: those in a window; `:checktime N`
    LOG + START + ["edit gb"] + CHANGE + ["checktime"],
    LOG + START + ["edit gb"] + CHANGE + ["checktime 1"],
    LOG + START + ["edit gb"] + CHANGE + [NOAR, "checktime 1"],
    LOG + START + ["checktime 99"],
    LOG + START + ["checktime x"],
    LOG + START + ["1checktime"],
    LOG + START + ["edit gb"] + CHANGE + ["checktime", "echo 'mid' getbufline(1, 1, '$')", "buffer 1"],
    LOG + START + ["edit gb"] + CHANGE + [NOAR, "buffer 1"],
    LOG + START + ["edit gb"] + CHANGE + ["edit fa"],
    LOG + START + ["edit gb"] + CHANGE + [NOAR, "edit fa"],
    LOG + START + ["edit gb"] + CHANGE + ["edit! fa"],
    LOG + START + ["set nohidden", "edit gb"] + CHANGE + [NOAR, "edit fa"],
    LOG + START + ["tabnew gb"] + CHANGE + ["checktime"],
    # a buffer that is no file, or not the file it was read from
    LOG + START + ["setlocal bt=nofile"] + CHANGE + ["checktime"],
    LOG + START + ["setlocal bt=nowrite"] + CHANGE + ["checktime"],
    LOG + START + ["file ot"] + CHANGE + ["checktime"],
    LOG + START + ["file ot"] + put(["o"], 7, "ot") + ["checktime"],
    LOG + START + ["file ot", "w"] + put(["o"], 7, "ot") + ["checktime"],
    # a write: the new time is the one of the buffer
    LOG + START + ["call setline(1, 'changed')", "w", "checktime"],
    LOG + START + ["call setline(1, 'changed')", "w"] + put(["w"], 8) + [NOAR, "checktime"],
    LOG + START + CHANGE + ["w!", "checktime"],
    LOG + START + CHANGE + ["w! ot", NOAR, "checktime"],
    LOG + START + CHANGE + ["2,3w! >>", NOAR, "checktime"],
    # what the reload keeps: marks, options, folds
    LOG + START + ["normal! 2Gma4Gmb", "setlocal sw=3 fdm=manual", "1,3fold"] + CHANGE + ["checktime",
     "echo getpos(\"'a\") getpos(\"'b\") &sw foldclosed(1) foldclosed(2)"],
    LOG + START + ["setlocal ft=xyz"] + CHANGE + ["checktime", "echo &ft"],
    LOG + START + ["setlocal ro"] + CHANGE + ["checktime"],
    # :drop of a file in a window reloads it as if 'autoread' were set, unless the buffer is changed
    LOG + START + [NOAR, "split", "enew"] + CHANGE + ["drop fa", "echo &l:ar"],
    LOG + START + [NOAR, "normal! x", "split", "enew"] + CHANGE + ["drop fa"],
    # :diffupdate! (without linematch: Neovim runs it only for lines below a `w_botline` the reload leaves as it was)
    LOG + START + ["set diffopt-=linematch:40", "diffthis"] + put(["a", "b"], 0, "gb") + ["vsplit gb", "diffthis"] + put(["a", "B"], 9, "gb")
    + ["diffupdate!", "echo getbufline('gb', 1, '$') diff_filler(2) diff_hlID(2, 1)"],
    LOG + START + ["diffthis"] + put(["a", "b"], 0, "gb") + ["vsplit gb", "diffthis"] + put(["a", "B"], 9, "gb")
    + ["diffupdate", "echo getbufline('gb', 1, '$')"],
    LOG + START + ["diffthis"] + put(["a", "b"], 0, "gb") + ["vsplit gb", "diffthis"] + put(["a", "B"], 9, "gb")
    + [NOAR, "diffupdate!", "echo getbufline('gb', 1, '$')"],
]

out = []
for lines in CASES:
    out.append("\n".join([*lines, STATE]))
print('\n"---\n'.join(out))
