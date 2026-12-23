echo histnr('cmd')
"---
echo histadd('cmd', 'one') histnr('cmd') histget('cmd') histget('cmd', -1) histget('cmd', 1)
"---
echo histdel('cmd')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | echo histdel('cmd') histnr('cmd') string(histget('cmd'))
"---
echo histnr('search')
"---
echo histadd('search', 'one') histnr('search') histget('search') histget('search', -1) histget('search', 1)
"---
echo histdel('search')
"---
call histadd('search', 'a') | call histadd('search', 'b') | echo histdel('search') histnr('search') string(histget('search'))
"---
echo histnr('expr')
"---
echo histadd('expr', 'one') histnr('expr') histget('expr') histget('expr', -1) histget('expr', 1)
"---
echo histdel('expr')
"---
call histadd('expr', 'a') | call histadd('expr', 'b') | echo histdel('expr') histnr('expr') string(histget('expr'))
"---
echo histnr('input')
"---
echo histadd('input', 'one') histnr('input') histget('input') histget('input', -1) histget('input', 1)
"---
echo histdel('input')
"---
call histadd('input', 'a') | call histadd('input', 'b') | echo histdel('input') histnr('input') string(histget('input'))
"---
echo histnr('debug')
"---
echo histadd('debug', 'one') histnr('debug') histget('debug') histget('debug', -1) histget('debug', 1)
"---
echo histdel('debug')
"---
call histadd('debug', 'a') | call histadd('debug', 'b') | echo histdel('debug') histnr('debug') string(histget('debug'))
"---
echo histnr(':')
"---
echo histadd(':', 'one') histnr(':') histget(':') histget(':', -1) histget(':', 1)
"---
echo histdel(':')
"---
call histadd(':', 'a') | call histadd(':', 'b') | echo histdel(':') histnr(':') string(histget(':'))
"---
echo histnr('/')
"---
echo histadd('/', 'one') histnr('/') histget('/') histget('/', -1) histget('/', 1)
"---
echo histdel('/')
"---
call histadd('/', 'a') | call histadd('/', 'b') | echo histdel('/') histnr('/') string(histget('/'))
"---
echo histnr('?')
"---
echo histadd('?', 'one') histnr('?') histget('?') histget('?', -1) histget('?', 1)
"---
echo histdel('?')
"---
call histadd('?', 'a') | call histadd('?', 'b') | echo histdel('?') histnr('?') string(histget('?'))
"---
echo histnr('=')
"---
echo histadd('=', 'one') histnr('=') histget('=') histget('=', -1) histget('=', 1)
"---
echo histdel('=')
"---
call histadd('=', 'a') | call histadd('=', 'b') | echo histdel('=') histnr('=') string(histget('='))
"---
echo histnr('@')
"---
echo histadd('@', 'one') histnr('@') histget('@') histget('@', -1) histget('@', 1)
"---
echo histdel('@')
"---
call histadd('@', 'a') | call histadd('@', 'b') | echo histdel('@') histnr('@') string(histget('@'))
"---
echo histnr('>')
"---
echo histadd('>', 'one') histnr('>') histget('>') histget('>', -1) histget('>', 1)
"---
echo histdel('>')
"---
call histadd('>', 'a') | call histadd('>', 'b') | echo histdel('>') histnr('>') string(histget('>'))
"---
echo histnr('')
"---
echo histadd('', 'one') histnr('') histget('') histget('', -1) histget('', 1)
"---
echo histdel('')
"---
call histadd('', 'a') | call histadd('', 'b') | echo histdel('') histnr('') string(histget(''))
"---
echo histnr('c')
"---
echo histadd('c', 'one') histnr('c') histget('c') histget('c', -1) histget('c', 1)
"---
echo histdel('c')
"---
call histadd('c', 'a') | call histadd('c', 'b') | echo histdel('c') histnr('c') string(histget('c'))
"---
echo histnr('se')
"---
echo histadd('se', 'one') histnr('se') histget('se') histget('se', -1) histget('se', 1)
"---
echo histdel('se')
"---
call histadd('se', 'a') | call histadd('se', 'b') | echo histdel('se') histnr('se') string(histget('se'))
"---
echo histnr('SEARCH')
"---
echo histadd('SEARCH', 'one') histnr('SEARCH') histget('SEARCH') histget('SEARCH', -1) histget('SEARCH', 1)
"---
echo histdel('SEARCH')
"---
call histadd('SEARCH', 'a') | call histadd('SEARCH', 'b') | echo histdel('SEARCH') histnr('SEARCH') string(histget('SEARCH'))
"---
echo histnr('Ex')
"---
echo histadd('Ex', 'one') histnr('Ex') histget('Ex') histget('Ex', -1) histget('Ex', 1)
"---
echo histdel('Ex')
"---
call histadd('Ex', 'a') | call histadd('Ex', 'b') | echo histdel('Ex') histnr('Ex') string(histget('Ex'))
"---
echo histnr('x')
"---
echo histadd('x', 'one') histnr('x') histget('x') histget('x', -1) histget('x', 1)
"---
echo histdel('x')
"---
call histadd('x', 'a') | call histadd('x', 'b') | echo histdel('x') histnr('x') string(histget('x'))
"---
echo histnr('cmds')
"---
echo histadd('cmds', 'one') histnr('cmds') histget('cmds') histget('cmds', -1) histget('cmds', 1)
"---
echo histdel('cmds')
"---
call histadd('cmds', 'a') | call histadd('cmds', 'b') | echo histdel('cmds') histnr('cmds') string(histget('cmds'))
"---
echo histnr('::')
"---
echo histadd('::', 'one') histnr('::') histget('::') histget('::', -1) histget('::', 1)
"---
echo histdel('::')
"---
call histadd('::', 'a') | call histadd('::', 'b') | echo histdel('::') histnr('::') string(histget('::'))
"---
echo histnr(1)
"---
echo histadd(1, 'one') histnr(1) histget(1) histget(1, -1) histget(1, 1)
"---
echo histdel(1)
"---
call histadd(1, 'a') | call histadd(1, 'b') | echo histdel(1) histnr(1) string(histget(1))
"---
echo histnr(0)
"---
echo histadd(0, 'one') histnr(0) histget(0) histget(0, -1) histget(0, 1)
"---
echo histdel(0)
"---
call histadd(0, 'a') | call histadd(0, 'b') | echo histdel(0) histnr(0) string(histget(0))
"---
echo histnr([])
"---
echo histadd([], 'one') histnr([]) histget([]) histget([], -1) histget([], 1)
"---
echo histdel([])
"---
call histadd([], 'a') | call histadd([], 'b') | echo histdel([]) histnr([]) string(histget([]))
"---
echo histnr({})
"---
echo histadd({}, 'one') histnr({}) histget({}) histget({}, -1) histget({}, 1)
"---
echo histdel({})
"---
call histadd({}, 'a') | call histadd({}, 'b') | echo histdel({}) histnr({}) string(histget({}))
"---
echo histnr(1.5)
"---
echo histadd(1.5, 'one') histnr(1.5) histget(1.5) histget(1.5, -1) histget(1.5, 1)
"---
echo histdel(1.5)
"---
call histadd(1.5, 'a') | call histadd(1.5, 'b') | echo histdel(1.5) histnr(1.5) string(histget(1.5))
"---
echo histnr(v:null)
"---
echo histadd(v:null, 'one') histnr(v:null) histget(v:null) histget(v:null, -1) histget(v:null, 1)
"---
echo histdel(v:null)
"---
call histadd(v:null, 'a') | call histadd(v:null, 'b') | echo histdel(v:null) histnr(v:null) string(histget(v:null))
"---
echo histadd('cmd', 'x') histnr('cmd') string(histget('cmd'))
"---
echo histadd('cmd', '') histnr('cmd') string(histget('cmd'))
"---
echo histadd('cmd', 1) histnr('cmd') string(histget('cmd'))
"---
echo histadd('cmd', []) histnr('cmd') string(histget('cmd'))
"---
echo histadd('cmd', 1.5) histnr('cmd') string(histget('cmd'))
"---
echo histadd('cmd', v:true) histnr('cmd') string(histget('cmd'))
"---
echo histadd('cmd', 'a b') histnr('cmd') string(histget('cmd'))
"---
echo histadd('cmd', "tab\tx") histnr('cmd') string(histget('cmd'))
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo string(histget('cmd', -5)) histnr('cmd')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo string(histget('cmd', -4)) histnr('cmd')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo string(histget('cmd', -3)) histnr('cmd')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo string(histget('cmd', -2)) histnr('cmd')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo string(histget('cmd', -1)) histnr('cmd')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo string(histget('cmd', 0)) histnr('cmd')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo string(histget('cmd', 1)) histnr('cmd')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo string(histget('cmd', 2)) histnr('cmd')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo string(histget('cmd', 3)) histnr('cmd')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo string(histget('cmd', 4)) histnr('cmd')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo string(histget('cmd', 5)) histnr('cmd')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo string(histget('cmd', '2')) histnr('cmd')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo string(histget('cmd', 'x')) histnr('cmd')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo string(histget('cmd', [])) histnr('cmd')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo string(histget('cmd', 1.0)) histnr('cmd')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo string(histget('cmd', v:null)) histnr('cmd')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo histdel('cmd', -4) histnr('cmd')
echo map(range(-4, 5), 'histget("cmd", v:val)')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo histdel('cmd', -3) histnr('cmd')
echo map(range(-4, 5), 'histget("cmd", v:val)')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo histdel('cmd', -1) histnr('cmd')
echo map(range(-4, 5), 'histget("cmd", v:val)')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo histdel('cmd', 0) histnr('cmd')
echo map(range(-4, 5), 'histget("cmd", v:val)')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo histdel('cmd', 1) histnr('cmd')
echo map(range(-4, 5), 'histget("cmd", v:val)')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo histdel('cmd', 2) histnr('cmd')
echo map(range(-4, 5), 'histget("cmd", v:val)')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo histdel('cmd', 3) histnr('cmd')
echo map(range(-4, 5), 'histget("cmd", v:val)')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo histdel('cmd', 4) histnr('cmd')
echo map(range(-4, 5), 'histget("cmd", v:val)')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo histdel('cmd', 5) histnr('cmd')
echo map(range(-4, 5), 'histget("cmd", v:val)')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo histdel('cmd', 'b') histnr('cmd')
echo map(range(-4, 5), 'histget("cmd", v:val)')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo histdel('cmd', '^a') histnr('cmd')
echo map(range(-4, 5), 'histget("cmd", v:val)')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo histdel('cmd', 'c$') histnr('cmd')
echo map(range(-4, 5), 'histget("cmd", v:val)')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo histdel('cmd', '.') histnr('cmd')
echo map(range(-4, 5), 'histget("cmd", v:val)')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo histdel('cmd', '') histnr('cmd')
echo map(range(-4, 5), 'histget("cmd", v:val)')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo histdel('cmd', 'x') histnr('cmd')
echo map(range(-4, 5), 'histget("cmd", v:val)')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo histdel('cmd', 'B') histnr('cmd')
echo map(range(-4, 5), 'histget("cmd", v:val)')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo histdel('cmd', '\\a') histnr('cmd')
echo map(range(-4, 5), 'histget("cmd", v:val)')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo histdel('cmd', 1.0) histnr('cmd')
echo map(range(-4, 5), 'histget("cmd", v:val)')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo histdel('cmd', []) histnr('cmd')
echo map(range(-4, 5), 'histget("cmd", v:val)')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo histdel('cmd', v:true) histnr('cmd')
echo map(range(-4, 5), 'histget("cmd", v:val)')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo histdel('cmd', -1) histdel('cmd', -1) histdel('cmd', -1) histdel('cmd', -1) histnr('cmd')
call histadd('cmd', 'z')
echo histnr('cmd') histget('cmd', 1) histget('cmd', 5)
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
call histdel('cmd')
call histadd('cmd', 'z')
echo histnr('cmd') histget('cmd', 1)
"---
call histadd('/', 'a') | call histadd('?', 'a') | echo histnr('/') histget('search', 1) histget('search', 2)
"---
call histadd('=', '1+1') | call histadd('@', 'in') | call histadd('>', 'dbg')
echo histnr('expr') histnr('input') histnr('debug') histnr('cmd') histnr('search')
"---
set history=0
echo &history
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo histnr('cmd') map(range(-4, 5), 'histget("cmd", v:val)')
"---
set history=1
echo &history
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo histnr('cmd') map(range(-4, 5), 'histget("cmd", v:val)')
"---
set history=2
echo &history
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo histnr('cmd') map(range(-4, 5), 'histget("cmd", v:val)')
"---
set history=3
echo &history
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo histnr('cmd') map(range(-4, 5), 'histget("cmd", v:val)')
"---
set history=10000
echo &history
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo histnr('cmd') map(range(-4, 5), 'histget("cmd", v:val)')
"---
set history=10001
echo &history
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo histnr('cmd') map(range(-4, 5), 'histget("cmd", v:val)')
"---
set history=-1
echo &history
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
echo histnr('cmd') map(range(-4, 5), 'histget("cmd", v:val)')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
set history=2 | call histadd('cmd', 'd')
echo histnr('cmd') map(range(-4, 5), 'histget("cmd", v:val)')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
set history=2
echo histnr('cmd') map(range(-4, 5), 'histget("cmd", v:val)')
"---
call histadd('cmd', 'a') | call histadd('cmd', 'b') | call histadd('cmd', 'c') | call histadd('cmd', 'a')
set history=0 | echo histadd('cmd', 'd')
echo histnr('cmd') histget('cmd') histdel('cmd') histdel('cmd', 1)
"---
set history=0
echo histadd('cmd', 'd') histnr('cmd') histget('cmd') histdel('cmd') histdel('cmd', 'd')
"---
sandbox echo histadd('cmd', 'x')
echo histnr('cmd')
"---
sandbox echo histdel('cmd') histget('cmd') histnr('cmd')
"---
echo histadd('cmd', 'x') histadd('cmd', 'x') histnr('cmd') histget('cmd', 1) histget('cmd', 2)
"---
call histadd('cmd', 'e0') | call histadd('cmd', 'e1') | call histadd('cmd', 'e2')
call histdel('cmd', 'e[15]')
echo histnr('cmd') map(range(1, 20), 'histget("cmd", v:val)')
"---
call histadd('cmd', 'e0') | call histadd('cmd', 'e1') | call histadd('cmd', 'e2') | call histadd('cmd', 'e3') | call histadd('cmd', 'e4') | call histadd('cmd', 'e5')
call histdel('cmd', 'e[25]')
echo histnr('cmd') map(range(1, 20), 'histget("cmd", v:val)')
"---
call histadd('cmd', 'e0') | call histadd('cmd', 'e1') | call histadd('cmd', 'e2') | call histadd('cmd', 'e3') | call histadd('cmd', 'e4') | call histadd('cmd', 'e5') | call histadd('cmd', 'e6') | call histadd('cmd', 'e7') | call histadd('cmd', 'e8')
call histdel('cmd', 'e[35]')
echo histnr('cmd') map(range(1, 20), 'histget("cmd", v:val)')
"---
call histadd('cmd', 'e0') | call histadd('cmd', 'e1') | call histadd('cmd', 'e2') | call histadd('cmd', 'e3') | call histadd('cmd', 'e4') | call histadd('cmd', 'e5') | call histadd('cmd', 'e6') | call histadd('cmd', 'e7') | call histadd('cmd', 'e8') | call histadd('cmd', 'e9') | call histadd('cmd', 'e10') | call histadd('cmd', 'e11')
call histdel('cmd', 'e[45]')
echo histnr('cmd') map(range(1, 20), 'histget("cmd", v:val)')
"---
call histadd('cmd', 'e0') | call histadd('cmd', 'e1') | call histadd('cmd', 'e2') | call histadd('cmd', 'e3') | call histadd('cmd', 'e4') | call histadd('cmd', 'e5') | call histadd('cmd', 'e6') | call histadd('cmd', 'e7') | call histadd('cmd', 'e8') | call histadd('cmd', 'e9') | call histadd('cmd', 'e10') | call histadd('cmd', 'e11') | call histadd('cmd', 'e12') | call histadd('cmd', 'e13') | call histadd('cmd', 'e14')
call histdel('cmd', 'e[55]')
echo histnr('cmd') map(range(1, 20), 'histget("cmd", v:val)')
"---
call setline(1, ['foo bar', 'baz'])
silent normal *
echo histnr('/') string(histget('/'))
"---
call setline(1, ['foo bar', 'baz'])
silent normal #
echo histnr('/') string(histget('/'))
"---
call setline(1, ['foo bar', 'baz'])
silent normal w*#
echo histnr('/') string(histget('/', -1)) string(histget('/', -2))
"---
call setline(1, ['...x', 'baz'])
silent normal *
echo histnr('/') string(histget('/'))
"---
call setline(1, ['a/b?c', 'baz'])
silent normal l*
echo histnr('/') string(histget('/'))
"---
call setline(1, ['$x~y[z', 'baz'])
silent normal *
echo histnr('/') string(histget('/'))
"---
call setline(1, ['a/b?c', 'baz'])
silent normal l#
echo histnr('/') string(histget('/'))
"---
call setline(1, ['foo bar', 'foo'])
silent normal **
echo histnr('/') string(histget('/'))
"---
call setline(1, ['foo bar', 'baz'])
s/foo/x/
echo histnr('/') string(histget('/'))
"---
call setline(1, ['foo bar', 'baz'])
s/foo/x/ | s//y/
echo histnr('/') string(histget('/'))
"---
call setline(1, ['foo bar', 'baz'])
g/ba/s/a/e/
echo histnr('/') string(histget('/', 1)) string(histget('/', 2))
"---
call setline(1, ['foo bar', 'baz'])
/baz/d
echo histnr('/') string(histget('/'))
"---
call setline(1, ['foo bar', 'baz'])
keeppatterns s/foo/x/
echo histnr('/') string(histget('/'))
"---
call setline(1, ['foo bar', 'baz'])
call search('baz')
echo histnr('/')
"---
call setline(1, ['foo bar', 'baz'])
call feedkeys(":echo 1\r", 'xt')
echo histnr(':') string(histget(':'))
"---
call setline(1, ['foo bar', 'baz'])
call feedkeys(":echo 1\r", 'x')
echo histnr(':') string(histget(':'))
"---
call feedkeys(":call histadd(':', 'in')\r", 'xt')
echo histnr(':') map(range(1, 3), 'histget(":", v:val)')
"---
call feedkeys(":echo histnr('')\r", 'xt')
"---
call feedkeys(":echo histget('', -1)\r", 'xt')
"---
echo getenv('RIM_TEST_NOPE') type(getenv('RIM_TEST_NOPE')) getenv('')
"---
call setenv('RIM_TEST_X', 'abc')
echo getenv('RIM_TEST_X') type(getenv('RIM_TEST_X')) exists('$RIM_TEST_X') string($RIM_TEST_X) get(environ(), 'RIM_TEST_X', 'none')
call setenv('RIM_TEST_X', v:null)
"---
call setenv('RIM_TEST_X', '')
echo getenv('RIM_TEST_X') type(getenv('RIM_TEST_X')) exists('$RIM_TEST_X') string($RIM_TEST_X) get(environ(), 'RIM_TEST_X', 'none')
call setenv('RIM_TEST_X', v:null)
"---
call setenv('RIM_TEST_X', 12)
echo getenv('RIM_TEST_X') type(getenv('RIM_TEST_X')) exists('$RIM_TEST_X') string($RIM_TEST_X) get(environ(), 'RIM_TEST_X', 'none')
call setenv('RIM_TEST_X', v:null)
"---
call setenv('RIM_TEST_X', 1.5)
echo getenv('RIM_TEST_X') type(getenv('RIM_TEST_X')) exists('$RIM_TEST_X') string($RIM_TEST_X) get(environ(), 'RIM_TEST_X', 'none')
call setenv('RIM_TEST_X', v:null)
"---
call setenv('RIM_TEST_X', v:true)
echo getenv('RIM_TEST_X') type(getenv('RIM_TEST_X')) exists('$RIM_TEST_X') string($RIM_TEST_X) get(environ(), 'RIM_TEST_X', 'none')
call setenv('RIM_TEST_X', v:null)
"---
call setenv('RIM_TEST_X', v:null)
echo getenv('RIM_TEST_X') type(getenv('RIM_TEST_X')) exists('$RIM_TEST_X') string($RIM_TEST_X) get(environ(), 'RIM_TEST_X', 'none')
call setenv('RIM_TEST_X', v:null)
"---
call setenv('RIM_TEST_X', [])
echo getenv('RIM_TEST_X') type(getenv('RIM_TEST_X')) exists('$RIM_TEST_X') string($RIM_TEST_X) get(environ(), 'RIM_TEST_X', 'none')
call setenv('RIM_TEST_X', v:null)
"---
call setenv('RIM_TEST_X', 'a=b')
echo getenv('RIM_TEST_X') type(getenv('RIM_TEST_X')) exists('$RIM_TEST_X') string($RIM_TEST_X) get(environ(), 'RIM_TEST_X', 'none')
call setenv('RIM_TEST_X', v:null)
"---
call setenv('RIM_TEST_X', 'a') | call setenv('RIM_TEST_X', v:null)
echo getenv('RIM_TEST_X') exists('$RIM_TEST_X') has_key(environ(), 'RIM_TEST_X')
"---
echo setenv([], 'a')
"---
echo setenv('', 'a')
"---
sandbox call setenv('RIM_TEST_X', 'a')
echo getenv('RIM_TEST_X')
"---
let $RIM_TEST_X = 'q' | echo getenv('RIM_TEST_X') environ()['RIM_TEST_X']
call setenv('RIM_TEST_X', v:null)
"---
echo type(environ()) has_key(environ(), 'PATH') environ()['PATH'] == $PATH
"---
echo getenv([])
"---
echo type(getpid()) getpid() > 0 getpid() == getpid()
"---
echo type(hostname()) len(hostname()) > 0
"---
echo type(stdpath('config'))
"---
echo type(stdpath('data'))
"---
echo type(stdpath('cache'))
"---
echo type(stdpath('state'))
"---
echo type(stdpath('log'))
"---
echo type(stdpath('run'))
"---
echo type(stdpath('config_dirs'))
"---
echo type(stdpath('data_dirs'))
"---
echo string(stdpath('x'))
"---
echo string(stdpath(''))
"---
echo string(stdpath('CONFIG'))
"---
echo string(stdpath(1))
"---
echo string(stdpath([]))
"---
echo string(stdpath('config '))
"---
echo stdpath('log') == stdpath('state')
"---
let $XDG_CONFIG_HOME = '/x/y' | echo fnamemodify(stdpath('config'), ':h')
unlet $XDG_CONFIG_HOME
"---
let $XDG_CONFIG_DIRS = '/a:/b/::/a' | echo map(stdpath('config_dirs'), 'fnamemodify(v:val, ":h")')
unlet $XDG_CONFIG_DIRS
"---
let $XDG_DATA_DIRS = '' | echo stdpath('data_dirs')
unlet $XDG_DATA_DIRS
"---
let $XDG_RUNTIME_DIR = '/run/x' | echo stdpath('run')
unlet $XDG_RUNTIME_DIR
"---
let t = tempname() | echo type(t) t =~ '^/' t != tempname() isdirectory(fnamemodify(t, ':h')) fnamemodify(t, ':t') =~ '^[0-9][0-9]*$' filereadable(t)
"---
echo fnamemodify(tempname(), ':h') == fnamemodify(tempname(), ':h')
"---
call mkdir('w') | cd w
call writefile(['a'], 'f')
echo setfperm('f', 'rwx------') getfperm('f') setfperm('f', 'r--r--r--') getfperm('f') filewritable('f') filereadable('f') file_readable('f')
"---
call mkdir('w') | cd w
call writefile(['a'], 'f')
echo setfperm('f', 'rw-r--r--') getfperm('f')
"---
call mkdir('w') | cd w
call writefile(['a'], 'f')
echo setfperm('f', 'xxxxxxxxx') getfperm('f')
"---
call mkdir('w') | cd w
call writefile(['a'], 'f')
echo setfperm('f', '---------') getfperm('f')
"---
call mkdir('w') | cd w
call writefile(['a'], 'f')
echo setfperm('f', 'rw') getfperm('f')
"---
call mkdir('w') | cd w
call writefile(['a'], 'f')
echo setfperm('f', '') getfperm('f')
"---
call mkdir('w') | cd w
call writefile(['a'], 'f')
echo setfperm('f', 'rwxrwxrwxr') getfperm('f')
"---
call mkdir('w') | cd w
call writefile(['a'], 'f')
echo setfperm('f', 123456789) getfperm('f')
"---
call mkdir('w') | cd w
call writefile(['a'], 'f')
echo setfperm('f', []) getfperm('f')
"---
call mkdir('w') | cd w
call writefile(['a'], 'f')
echo setfperm('f', 'r-x-w-r--') getfperm('f')
"---
call mkdir('w') | cd w
echo setfperm('nope', 'rwxrwxrwx') string(getfperm('nope')) setfperm([], 'rwxrwxrwx')
"---
call mkdir('w') | cd w
call mkdir('d') | echo setfperm('d', 'rwx------') getfperm('d') filewritable('d') getftype('d')
"---
call mkdir('w') | cd w
echo getftime('nope') getftime('') getftime([])
"---
call mkdir('w') | cd w
call writefile(['a'], 'f')
echo getftime('f') > 1000000000 getftime('f') == getftime('f') getftime('f') <= localtime()
"---
call mkdir('w') | cd w
call writefile(['a'], 'f') | call mkdir('d')
echo getftype('f') getftype('d') getftype('.') string(getftype('nope')) getftype('/dev/null') getftype('/')
"---
call mkdir('w') | cd w
call writefile(['a'], 'f') | call system('ln -s f l; ln -s nope dl; mkfifo p')
echo getftype('l') getftype('dl') getftype('p') getfperm('dl') getftime('dl') filereadable('dl') filewritable('dl')
"---
call mkdir('w') | cd w
call writefile(['a'], 'f') | call mkdir('d')
echo filewritable('f') filewritable('d') filewritable('.') filewritable('nope') filewritable('') filewritable('/')
"---
call mkdir('w') | cd w
echo readdir('.')
"---
call mkdir('w') | cd w
call writefile([], 'b') | call writefile([], 'a') | call mkdir('c') | call writefile([], '.h') | call writefile([], 'Bx')
echo readdir('.')
"---
call mkdir('w') | cd w
call writefile([], 'b') | call writefile([], 'a') | call mkdir('c') | call writefile([], 'bb')
echo readdir('.', {n -> n =~ 'a'})
"---
call mkdir('w') | cd w
call writefile([], 'b') | call writefile([], 'a') | call mkdir('c') | call writefile([], 'bb')
echo readdir('.', 'v:val =~ "b"')
"---
call mkdir('w') | cd w
call writefile([], 'b') | call writefile([], 'a') | call mkdir('c') | call writefile([], 'bb')
echo readdir('.', {n -> -1})
"---
call mkdir('w') | cd w
call writefile([], 'b') | call writefile([], 'a') | call mkdir('c') | call writefile([], 'bb')
echo readdir('.', '[]')
"---
call mkdir('w') | cd w
call writefile([], 'b') | call writefile([], 'a') | call mkdir('c') | call writefile([], 'bb')
echo readdir('.', 'xx(')
"---
call mkdir('w') | cd w
call writefile([], 'b') | call writefile([], 'a') | call mkdir('c') | call writefile([], 'bb')
echo readdir('.', {n -> 'x'})
"---
call mkdir('w') | cd w
call writefile([], 'b') | call writefile([], 'a') | call mkdir('c') | call writefile([], 'bb')
echo readdir('.', '0')
"---
call mkdir('w') | cd w
call writefile([], 'b') | call writefile([], 'a') | call mkdir('c') | call writefile([], 'bb')
echo readdir('.', '1')
"---
call mkdir('w') | cd w
call writefile([], 'b') | call writefile([], 'a') | call mkdir('c') | call writefile([], 'bb')
echo readdir('.', {-> 1})
"---
call mkdir('w') | cd w
call writefile([], 'b') | call writefile([], 'a') | call mkdir('c') | call writefile([], 'bb')
echo readdir('.', 'v:val')
"---
call mkdir('w') | cd w
call writefile([], 'b') | call writefile([], 'a') | call mkdir('c') | call writefile([], 'bb')
echo readdir('.', function('len'))
"---
call mkdir('w') | cd w
call writefile([], 'b') | call writefile([], 'a') | call mkdir('c') | call writefile([], 'bb')
echo readdir('.', [])
"---
call mkdir('w') | cd w
call writefile([], 'b') | call writefile([], 'a') | call mkdir('c') | call writefile([], 'bb')
echo readdir('.', {})
"---
call mkdir('w') | cd w
call writefile([], 'b') | call writefile([], 'a') | call mkdir('c') | call writefile([], 'bb')
echo readdir('.', 1)
"---
call mkdir('w') | cd w
let v:errmsg = '' | echo readdir('nope') | echo v:errmsg
"---
call mkdir('w') | cd w
echo readdir('')
"---
call mkdir('w') | cd w
call mkdir('d/e', 'p') | call writefile([], 'd/x')
echo readdir('d') readdir('d/') readdir('d/e')
"---
call mkdir('w') | cd w
call writefile(['1'], 'f')
echo rename('f', 'g') readdir('.') readfile('g')
"---
call mkdir('w') | cd w
call writefile(['1'], 'f') | call writefile(['2'], 'g')
echo rename('f', 'g') readdir('.') readfile('g')
"---
call mkdir('w') | cd w
call writefile(['1'], 'f')
echo rename('f', 'f') readdir('.')
"---
call mkdir('w') | cd w
echo rename('nope', 'x') readdir('.')
"---
call mkdir('w') | cd w
call writefile(['1'], 'f') | call mkdir('d')
echo rename('f', 'd/f') readdir('.') readdir('d')
"---
call mkdir('w') | cd w
call mkdir('d') | call writefile(['1'], 'd/x')
echo rename('d', 'e') readdir('.') readdir('e')
"---
call mkdir('w') | cd w
call writefile(['1'], 'f')
sandbox echo rename('f', 'g')
echo readdir('.')
"---
call mkdir('w') | cd w
call writefile(['1'], 'f')
echo rename('f', []) readdir('.')
"---
call mkdir('w') | cd w
call writefile(['1'], 'f') | call mkdir('d')
echo rename('f', 'd') readdir('.')
"---
call mkdir('w') | cd w
call writefile([], 'f') | call system('ln -s f l')
echo resolve('l') resolve('./l') resolve('f') resolve('./f') resolve('nope') resolve('./nope') resolve('l/') resolve('')
"---
call mkdir('w') | cd w
call mkdir('d/e', 'p') | call writefile([], 'd/e/f') | call system('ln -s d/e le; ln -s le l2; ln -s e d/le2')
echo resolve('le') resolve('l2') resolve('le/f') resolve('l2/f') resolve('d/le2') resolve('d/le2/f') resolve('./l2/f') resolve('le/') resolve('le//')
"---
call mkdir('w') | cd w
call system('ln -s loop loop; ln -s a b; ln -s b a')
echo string(resolve('loop'))
echo string(resolve('a'))
"---
call mkdir('w') | cd w
call mkdir('d') | call system('ln -s ../d d/up; ln -s ./x d/dot')
echo resolve('d/up') resolve('d/dot') resolve('./d/dot') resolve('d/up/up/up')
"---
call mkdir('w') | cd w
echo resolve('a/../b') resolve('./a/./b') resolve('a//b') resolve('../x') resolve('././x') resolve('/') resolve('//') resolve('/./')
"---
call mkdir('w') | cd w
call system('ln -s /usr abs')
echo resolve('abs') resolve('./abs/') resolve('abs/bin')
"---
call mkdir('w') | cd w
call mkdir('d') | call system('ln -s d dl')
echo resolve(getcwd() . '/dl') == getcwd() . '/d' resolve(getcwd() . '/dl/') == getcwd() . '/d/'
"---
call mkdir('w') | cd w
echo resolve([]) resolve(1)
"---
call mkdir('w') | cd w
echo executable('sh') executable('nope_rim_xyz') executable('/bin/sh') executable('.') executable('/') executable('') executable('/nope/sh')
"---
call mkdir('w') | cd w
echo executable([])
echo executable(1)
"---
call mkdir('w') | cd w
call writefile(['#!/bin/sh'], 'x') | call setfperm('x', 'rwx------') | call writefile([], 'y')
echo executable('./x') executable('x') executable('./y') executable(getcwd() . '/x')
"---
call mkdir('w') | cd w
call writefile(['#!/bin/sh'], 'x') | call setfperm('x', 'rwx------')
echo exepath('./x') == getcwd() . '/x' exepath('x') exepath('nope_rim_xyz') exepath('sh') =~ '/sh$'
"---
call mkdir('w') | cd w
echo exepath('')
echo exepath(1)
echo exepath([])
"---
call mkdir('d') | let o = getcwd()
echo chdir('d') == o getcwd() == o . '/d'
echo chdir('..') == o . '/d' getcwd() == o
"---
call mkdir('d') | let o = getcwd()
echo string(chdir('nope')) getcwd() == o
"---
echo string(chdir(1)) string(chdir([])) string(chdir(v:null))
"---
call mkdir('d') | let o = getcwd()
echo string(chdir('d', 'x')) getcwd() == o
"---
call mkdir('d') | let o = getcwd()
echo chdir('d', 'global') == o getcwd() == o . '/d'
"---
call mkdir('d') | let o = getcwd()
echo chdir('d', 'tabpage') == o getcwd() == o . '/d'
"---
call mkdir('d') | let o = getcwd()
echo chdir('d', 'window') == o getcwd() == o . '/d'
"---
call mkdir('d') | let o = getcwd()
echo chdir('d', 1) == o getcwd() == o . '/d'
"---
call mkdir('d') | let o = getcwd()
echo chdir('d', []) == o getcwd() == o . '/d'
"---
call mkdir('d') | let o = getcwd()
call chdir('d') | echo chdir('-') == o . '/d' getcwd() == o
"---
echo string(chdir('-'))
"---
call mkdir('d') | let o = getcwd() | let g:ev = []
autocmd DirChangedPre * call add(g:ev, 'pre ' . v:event.scope . ' ' . (v:event.directory == o . '/d'))
autocmd DirChanged * call add(g:ev, v:event.scope . ' ' . v:event.cwd[-2:])
call chdir('d') | call chdir('.') | echo g:ev
"---
call mkdir('d') | let o = getcwd()
echo string(chdir(''))
echo getcwd() == o
"---
echo chdir('.') == getcwd()
"---
echo haslocaldir()
"---
echo haslocaldir(0)
"---
echo haslocaldir(1)
"---
echo haslocaldir(2)
"---
echo haslocaldir(-1)
"---
echo haslocaldir(-2)
"---
echo haslocaldir(0, 0)
"---
echo haslocaldir(0, 1)
"---
echo haslocaldir(0, 2)
"---
echo haslocaldir(-1, 0)
"---
echo haslocaldir(-1, -1)
"---
echo haslocaldir(0, -1)
"---
echo haslocaldir(1, 1)
"---
echo haslocaldir('x')
"---
echo haslocaldir([])
"---
echo haslocaldir(0, 'x')
"---
echo haslocaldir(-1, 2)
"---
echo haslocaldir(1000, 1)
"---
echo haslocaldir(1001, 1)
"---
split | echo haslocaldir(2) haslocaldir(3) haslocaldir(win_getid(1))
"---
uptime
echo execute('messages') =~# 'Up 0 seconds'
"---
uptime x
"---
uptime|echo 1
"---
filter /zz/ uptime
echo execute('messages')
"---
silent uptime
echo execute('messages')
"---
echo execute('uptime')
"---
upt
"---
let $XDG_STATE_HOME = getcwd() .. '/st'
let g:L = stdpath('log')
let g:r = getcwd()
try
  log foo
catch
  echo 'caught' substitute(v:exception, g:L, 'L', 'g')
endtry
echo substitute(v:errmsg, g:L, 'L', 'g')
echo substitute(execute('messages'), g:L, 'L', 'g')
echo bufname() winnr('$')
"---
let $XDG_STATE_HOME = getcwd() .. '/st'
let g:L = stdpath('log')
let g:r = getcwd()
call mkdir(g:L, 'p')
call writefile(['a', 'b', 'c'], g:L .. '/foo.log')
log foo
echo substitute(bufname(), g:L, 'L', 'g') line('.') winnr('$') tabpagenr('$') len(getbufinfo({'buflisted': 1}))
"---
let $XDG_STATE_HOME = getcwd() .. '/st'
let g:L = stdpath('log')
let g:r = getcwd()
call mkdir(g:L, 'p')
call writefile(['a', 'b', 'c'], g:L .. '/foo.log')
vertical log foo
echo substitute(bufname(), g:L, 'L', 'g') line('.') winnr('$') tabpagenr('$') len(getbufinfo({'buflisted': 1})) winwidth(0) < &columns
"---
let $XDG_STATE_HOME = getcwd() .. '/st'
let g:L = stdpath('log')
let g:r = getcwd()
call mkdir(g:L, 'p')
call writefile(['a', 'b', 'c'], g:L .. '/foo.log')
tab log foo
echo substitute(bufname(), g:L, 'L', 'g') line('.') winnr('$') tabpagenr('$') len(getbufinfo({'buflisted': 1}))
log foo
echo substitute(bufname(), g:L, 'L', 'g') line('.') winnr('$') tabpagenr('$') len(getbufinfo({'buflisted': 1}))
split
log foo
echo substitute(bufname(), g:L, 'L', 'g') line('.') winnr('$') tabpagenr('$') len(getbufinfo({'buflisted': 1}))
"---
let $XDG_STATE_HOME = getcwd() .. '/st'
let g:L = stdpath('log')
let g:r = getcwd()
call mkdir(g:L, 'p')
call writefile(['a', 'b', 'c'], g:L .. '/foo.log')
0tab log foo
echo substitute(bufname(), g:L, 'L', 'g') line('.') winnr('$') tabpagenr('$') len(getbufinfo({'buflisted': 1}))
"---
let $XDG_STATE_HOME = getcwd() .. '/st'
let g:L = stdpath('log')
let g:r = getcwd()
call mkdir(g:L, 'p')
call writefile(['a', 'b', 'c'], g:L .. '/foo.log')
botright log foo
echo substitute(bufname(), g:L, 'L', 'g') line('.') winnr('$') tabpagenr('$') len(getbufinfo({'buflisted': 1})) winnr()
"---
let $XDG_STATE_HOME = getcwd() .. '/st'
let g:L = stdpath('log')
let g:r = getcwd()
call mkdir(g:L .. '/sub', 'p')
call writefile(['a', 'b', 'c'], g:L .. '/sub/bar.log')
log sub/bar
echo substitute(bufname(), g:L, 'L', 'g') line('.')
log sub/bar|echo 'after'
"---
let $XDG_STATE_HOME = getcwd() .. '/st'
let g:L = stdpath('log')
let g:r = getcwd()
call mkdir(g:L, 'p')
silent log
echo substitute(bufname(), g:L, 'L', 'g') line('$') &buftype
"---
let $XDG_STATE_HOME = getcwd() .. '/st'
let g:L = stdpath('log')
let g:r = getcwd()
let $NVIM_LOG_FILE = getcwd() .. '/x.log'
call writefile(['a', 'b'], 'x.log')
log nvim
echo substitute(bufname(), g:r, 'R', 'g') line('.')
let $NVIM_LOG_FILE = ''
try
  log nvim
catch
  echo substitute(v:exception, g:L, 'L', 'g')
endtry
"---
let $XDG_STATE_HOME = getcwd() .. '/st'
let g:L = stdpath('log')
let g:r = getcwd()
call mkdir(g:L, 'p')
call writefile(['a', 'b', 'c'], g:L .. '/foo.log')
call setline(1, 'x')
try
  log foo
catch
  echo v:exception
endtry
echo substitute(bufname(), g:L, 'L', 'g') line('.')
"---
let $XDG_STATE_HOME = getcwd() .. '/st'
let g:L = stdpath('log')
let g:r = getcwd()
call mkdir(g:L, 'p')
call writefile(['a', 'b', 'c'], g:L .. '/foo.log')
log! foo
"---
let $XDG_STATE_HOME = getcwd() .. '/st'
let g:L = stdpath('log')
let g:r = getcwd()
call mkdir(g:L, 'p')
call writefile(['a', 'b', 'c'], g:L .. '/foo.log')
log   foo
echo substitute(bufname(), g:L, 'L', 'g') line('.') winnr('$') tabpagenr('$') len(getbufinfo({'buflisted': 1}))
