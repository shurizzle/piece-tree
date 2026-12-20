#!/usr/bin/env python3
"""Writes the cases of the corpus `reindent` to stdout (record them with tools/vimscript_oracle.py).

Usage: python3 -I tools/reindent_cases.py > crates/rim/src/editor/script/cases/reindent.vim
"""
CASES = []

HELP = """function! St()
  return [getline(1, '$'), getpos('.'), getpos("'["), getpos("']")]
endfunction"""

def add(lines):
    CASES.append("\n".join(HELP.splitlines() + lines))

# operator shapes and lines
add(["set et sw=2", "call setline(1, ['  a', '  b', '  c'])", "call cursor(1, 1)", "normal! gg=G", "echo St()"])
add(["set et sw=2", "call setline(1, ['  a', '  b', '  c'])", "call cursor(1, 2)", "normal! ==", "echo St()"])
add(["set et sw=2", "call setline(1, ['a', '  b', '  c', 'd'])", "call cursor(1, 1)", "normal! 3==", "echo St()"])
add(["set et sw=2", "call setline(1, ['  a', '  b', '  c', '  d'])", "call cursor(1, 2)", "normal! Vj=", "echo St()"])
add(["set et sw=2", "call setline(1, ['  a', '  b', '  c', '  d'])", "call cursor(1, 2)", "normal! vj=", "echo St()"])
add(["set et sw=2", "call setline(1, ['  a', '  b', '  c', '  d'])", "call cursor(3, 2)", "normal! =ip", "echo St()"])
add(["set et sw=2", "call setline(1, ['  a', '  b', '  c', '  d'])", "call cursor(1, 1)", "normal! =}", "echo St()"])
add(["set et sw=2", "call setline(1, ['  a', '', '   ', '  d'])", "normal! gg=G", "echo St()"])
add(["set et sw=2", "call setline(1, ['\ta', '  b'])", "normal! gg=G", "echo St()"])
add(["set et sw=4", "call setline(1, ['\ta', '  b'])", "normal! gg=G", "echo St()"])
add(["set noet ts=8 sw=2", "call setline(1, ['     a', '        b'])", "normal! gg=G", "echo St()"])
add(["set et sw=2", "call setline(1, ['  a', '  b', '  c', '  d'])", "normal! gg=G", "undo", "echo St()"])
add(["set et sw=2", "call setline(1, ['  a', '  b'])", "setlocal nomodifiable", "normal! gg=G", "echo St() v:errmsg"])
add(["set et sw=2", "call setline(1, ['  a', '  b', '  c'])", "call cursor(1, 2)", "normal! =", "echo St() v:errmsg"])
add(["set et sw=2", "call setline(1, ['  a', '  b', '  c'])", "call cursor(1, 2)", "normal! 2="])

# equalprg
add(["call setline(1, ['  a', '  b', '  c'])", "let &equalprg = \"sed 's/^/>/'\"" , "call cursor(1, 2)", "normal! gg=G", "echo St() getreg('=')"])
add(["call setline(1, ['  a', '  b'])", "let &equalprg = \"sed 's/^/>/'\"" , "call cursor(2, 1)", "normal! ==", "echo St()"])
add(["call setline(1, ['  a', '  b', '  c'])", "let &equalprg = 'cat'", "call cursor(1, 1)", "normal! Vj=", "echo St()"])
add(["call setline(1, ['  a', '  b', '  c'])", "let &equalprg = \"sed '2d'\"", "normal! gg=G", "echo St()"])
add(["call setline(1, ['  a', '  b'])", "let &equalprg = 'sed s/^/x/'", "echo &equalprg &l:equalprg &g:equalprg"])
add(["call setline(1, ['  a', '  b'])", "setlocal equalprg=sed\\ s/^/x/", "echo &equalprg &l:equalprg &g:equalprg", "setglobal equalprg=sed\\ s/^/y/", "echo &equalprg &l:equalprg &g:equalprg", "setlocal equalprg=", "echo &equalprg &l:equalprg &g:equalprg", "normal! gg=G", "echo St()"])
add(["call setline(1, ['  a'])", "let &equalprg = 'nonexistent_cmd_xyz'", "normal! ==", "echo St() v:shell_error"])

# indentexpr
add(["call setline(1, ['  a', '  b', '  c'])", "let &indentexpr = 'v:lnum * 2'", "call cursor(1, 1)", "normal! gg=G", "echo St()"])
add(["call setline(1, ['  a', '  b', '  c'])", "let &indentexpr = 'indent(v:lnum) + 1'", "normal! gg=G", "echo St()"])
add(["call setline(1, ['  a', '  b', '  c'])", "let &indentexpr = 'indent(v:lnum - 1) + 2'", "normal! gg=G", "echo St()"])
add(["call setline(1, ['  a', '  b'])", "function! Ind()", "  return v:lnum * 3", "endfunction", "let &indentexpr = 'Ind()'", "normal! gg=G", "echo St()"])
add(["call setline(1, ['  a', '  b'])", "let g:log = []", "let &indentexpr = 'execute(\"let g:log += [v:lnum, line(\\\".\\\"), col(\\\".\\\")]\") | 3'", "call cursor(1, 2)", "normal! gg=G", "echo St() g:log"])
add(["call setline(1, ['  a', '  b'])", "let &indentexpr = 'v:lnum == 1 ? 5 : -1'", "normal! gg=G", "echo St()"])
add(["call setline(1, ['  a', '  b'])", "let &indentexpr = '\"7\"'", "normal! gg=G", "echo St()"])
add(["call setline(1, ['  a', '  b'])", "let &indentexpr = 'nosuchfunc()'", "normal! gg=G", "echo St() v:errmsg"])
add(["call setline(1, ['  a', '  b'])", "let &indentexpr = 'cursor(2, 1) | 3'", "call cursor(1, 2)", "normal! gg=G", "echo St() getpos('.')"])
add(["call setline(1, ['  a', '  b'])", "set noet ts=8 sw=2", "let &indentexpr = '5'", "normal! gg=G", "echo St()"])
add(["call setline(1, ['  a', '  b'])", "let &indentexpr = 'setline(1, \"changed\") | 2'", "normal! gg=G", "echo St() v:errmsg"])
add(["call setline(1, ['  a', '  b'])", "let &indentexpr = '[1]'", "normal! gg=G", "echo St() v:errmsg"])

# C indenting (get_c_indent): blocks, statements, comments, closing braces
add(["set cindent et sw=2", "call setline(1, ['if (x) {', 'y;', '}'])", "normal! gg=G", "echo St()"])
add(["set cindent et sw=2", "call setline(1, ['if (x) {', 'y;', 'z;', '}'])", "normal! gg=G", "echo St()"])
add(["set cindent et sw=2", "call setline(1, ['if (x) {', 'if (y) {', 'z;', '}', '}'])", "normal! gg=G", "echo St()"])
add(["set cindent et sw=2", "call setline(1, ['if (x)', '{', 'y;', '}'])", "normal! gg=G", "echo St()"])
add(["set cindent et sw=2", "call setline(1, ['  {', 'a;', '  }'])", "normal! gg=G", "echo St()"])
add(["set cindent et sw=2", "call setline(1, ['\tif (x) {', 'y;', '\t}'])", "normal! gg=G", "echo St()"])
add(["set cindent noet ts=8 sw=2", "call setline(1, ['if (x) {', 'y;', '}'])", "normal! gg=G", "echo St()"])
add(["set cindent et sw=2", "call setline(1, ['int x;', '  y = 2;', 'z;'])", "normal! gg=G", "echo St()"])
add(["set cindent et sw=2", "call setline(1, ['  a', '  b', '  c'])", "call cursor(2, 2)", "normal! ==", "echo St()"])
add(["set cindent et sw=2", "call setline(1, ['/*', 'x', '*/'])", "normal! gg=G", "echo St()"])
add(["set cindent et sw=2", "call setline(1, ['  /*', 'x', '*/'])", "normal! gg=G", "echo St()"])
add(["set cindent et sw=2", "call setline(1, ['  /* a', 'b', '*/'])", "normal! gg=G", "echo St()"])
add(["set cindent et sw=2", "call setline(1, ['if (x) {', '/*', ' * a', ' */', 'y;', '}'])", "normal! gg=G", "echo St()"])
add(["set cindent et sw=2", "call setline(1, ['if (x) {', '/* a', 'b', '*/', 'y;', '}'])", "normal! gg=G", "echo St()"])
add(["set cindent et sw=2", "call setline(1, ['if (x) {', '// a', '// b', 'y;', '}'])", "normal! gg=G", "echo St()"])
add(["set cindent et sw=2", "call setline(1, ['if (x) {', 'y; /*', 'z', '*/', '}'])", "normal! gg=G", "echo St()"])
add(["set cindent et sw=2 cino=>4", "call setline(1, ['if (x) {', 'y;', '}'])", "normal! gg=G", "echo St()"])
add(["set cindent et sw=2 cino=c5", "call setline(1, ['if (x) {', '/*', 'x', '*/', '}'])", "normal! gg=G", "echo St()"])
add(["set cindent et sw=2 cino=/3", "call setline(1, ['if (x) {', '/*', 'x', '*/', '}'])", "normal! gg=G", "echo St()"])
add(["echo &cindent &cinkeys &cinoptions &cinwords &cinscopedecls", "set cindent cinoptions=>2s cinkeys=0} cinscopedecls=public,foo", "echo &cindent &cinkeys &cinoptions &cinwords &cinscopedecls", "set nocindent", "echo &cindent"])

print("\n\"---\n".join(CASES))
