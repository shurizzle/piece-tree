#!/usr/bin/env python3
"""The corpus `readmsg`: the message `:edit` gives for a file it reads (`readfile` of fileio.c: `[New]`, `[New DIRECTORY]`, `[RO]`,
`[noeol]`, `[dos]`, `[mac]`, `[CR missing]`, `[ILLEGAL BYTE in line N]`, the counts with 'shortmess' `l`).

Usage: python3 -I tools/readmsg_cases.py > crates/rim/src/editor/script/cases/readmsg.vim
Then record it: python3 -I tools/vimscript_oracle.py crates/rim/src/editor/script/cases/readmsg.vim
"""

PRE = """set shortmess-=F noswapfile
function! Say(cmd) abort
  let m = execute(a:cmd)
  echo substitute(m, '[^ -~\\n]', '?', 'g')
  echo &fileformat &endofline &readonly &modified line('$')
endfunction
"""

W = lambda name, data: f"call writefile(0z{data.encode().hex().upper()}, '{name}', 'b')\n"

CASES = [
    "call Say('edit nofile')",
    "call Say('edit nodir/nofile')",
    "call Say('edit nodir/a/b')",
    "call mkdir('d')\ncall Say('edit d')",
    "call Say('edit! nofile')",
    "call Say('enew')\ncall Say('edit nofile2')\ncall Say('edit nofile')",
    "call Say('split nofile')",
    "call Say('new')",
    "call Say('view nofile')",
    "call Say('sview nofile')",
    "set shortmess+=l\ncall Say('edit nofile')",
    "set shortmess+=r\ncall Say('edit nofile')",
    "set shortmess+=F\ncall Say('edit nofile')",
    "silent call Say('edit nofile')",
    # counts and eol
    W("a", "x\ny\n") + "call Say('edit a')",
    W("a", "x\ny") + "call Say('edit a')",
    W("a", "") + "call Say('edit a')",
    W("a", "\n") + "call Say('edit a')",
    W("a", "x") + "call Say('edit a')",
    W("a", "x\ny\n") + "set shortmess+=l\ncall Say('edit a')",
    W("a", "x\ny") + "set shortmess+=l\ncall Say('edit a')",
    W("a", "x\n") + "set shortmess+=l\ncall Say('edit a')",
    # readonly
    W("a", "x\n") + "call setfperm('a', 'r--------')\ncall Say('edit a')",
    W("a", "x\n") + "call setfperm('a', 'r--------')\nset shortmess+=r\ncall Say('edit a')",
    W("a", "x") + "call setfperm('a', 'r--------')\ncall Say('edit a')",
    W("a", "x\n") + "call Say('view a')",
    W("a", "x\n") + "set readonly\ncall Say('edit! a')",
    # fileformat: dos (a file whose lines all end in CR LF; 'fileformats' and the mixed or CR only files are not ported)
    W("a", "x\r\ny\r\n") + "call Say('edit a')",
    W("a", "x\r\ny\r\n") + "set shortmess+=l\ncall Say('edit a')",
    W("a", "x\r\n") + "call Say('edit a')",
    W("a", "\r\n") + "call Say('edit a')",
    W("a", "x\r\ny\r\n") + "set fileformat=dos\ncall Say('edit! a')",
    W("a", "x\r\ny\r\n") + "set readonly\ncall Say('edit! a')",
    W("a", "x\r\ny\r\n") + "call setfperm('a', 'r--------')\ncall Say('edit a')",
    # the buffer is read again
    W("a", "x\r\ny\r\n") + "silent edit a\ncall Say('edit')",
    W("a", "x\r\ny\r\n") + "silent edit a\ncall Say('edit!')",
    W("a", "x\ny\n") + "silent edit a\ncall writefile(['p', 'q', 'r'], 'a')\ncall Say('edit!')",
    # several files
    W("a", "x\n") + W("b", "y\r\n") + "call Say('edit a')\ncall Say('edit b')\ncall Say('edit a')",
    W("a", "x\n") + W("b", "y\r\n") + "call Say('args a b')\ncall Say('next')",
    W("a", "x\n") + W("b", "y\r\n") + "call Say('split b')\ncall Say('edit a')",
    W("a", "x\n") + "call Say('read a')",
    W("a", "x\r\ny\r\n") + "call Say('read a')",
    W("a", "x\r\ny\r\n") + "call Say('0read a')",
    W("a", "x\n") + "call Say('read nofile')",
    W("a", "x\r\ny\r\n") + "call Say('sp a')\ncall Say('sp a')",
    W("a", "x\r\ny\r\n") + "call Say('badd a')\ncall Say('buffer a')",
    W("a", "x\r\ny\r\n") + "call Say('sbuffer a')",
    W("a", "x\n") + "set shortmess+=F\ncall Say('edit a')",
    W("a", "x\n") + "silent call Say('edit a')",
    W("a", "x\n") + "set nomore\ncall Say('edit a')",
]


def main():
    print('\n"---\n'.join(PRE + c for c in CASES))


main()
