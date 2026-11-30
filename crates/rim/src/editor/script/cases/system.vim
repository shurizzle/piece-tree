echo string(system('echo hi')) v:shell_error
"---
echo string(systemlist('echo hi')) v:shell_error
"---
echo string(systemlist('echo hi', '', 1)) v:shell_error
"---
echo string(systemlist('echo hi', 'x\ny', 0)) v:shell_error
"---
echo string(system('printf 'a\nb\n'')) v:shell_error
"---
echo string(systemlist('printf 'a\nb\n'')) v:shell_error
"---
echo string(systemlist('printf 'a\nb\n'', '', 1)) v:shell_error
"---
echo string(systemlist('printf 'a\nb\n'', 'x\ny', 0)) v:shell_error
"---
echo string(system('printf 'a\nb'')) v:shell_error
"---
echo string(systemlist('printf 'a\nb'')) v:shell_error
"---
echo string(systemlist('printf 'a\nb'', '', 1)) v:shell_error
"---
echo string(systemlist('printf 'a\nb'', 'x\ny', 0)) v:shell_error
"---
echo string(system('printf '\n\n'')) v:shell_error
"---
echo string(systemlist('printf '\n\n'')) v:shell_error
"---
echo string(systemlist('printf '\n\n'', '', 1)) v:shell_error
"---
echo string(systemlist('printf '\n\n'', 'x\ny', 0)) v:shell_error
"---
echo string(system('printf ''')) v:shell_error
"---
echo string(systemlist('printf ''')) v:shell_error
"---
echo string(systemlist('printf ''', '', 1)) v:shell_error
"---
echo string(systemlist('printf ''', 'x\ny', 0)) v:shell_error
"---
echo string(system('printf 'a\0b'')) v:shell_error
"---
echo string(systemlist('printf 'a\0b'')) v:shell_error
"---
echo string(systemlist('printf 'a\0b'', '', 1)) v:shell_error
"---
echo string(systemlist('printf 'a\0b'', 'x\ny', 0)) v:shell_error
"---
echo string(system('echo err >&2')) v:shell_error
"---
echo string(systemlist('echo err >&2')) v:shell_error
"---
echo string(systemlist('echo err >&2', '', 1)) v:shell_error
"---
echo string(systemlist('echo err >&2', 'x\ny', 0)) v:shell_error
"---
echo string(system('echo out; echo err >&2')) v:shell_error
"---
echo string(systemlist('echo out; echo err >&2')) v:shell_error
"---
echo string(systemlist('echo out; echo err >&2', '', 1)) v:shell_error
"---
echo string(systemlist('echo out; echo err >&2', 'x\ny', 0)) v:shell_error
"---
echo string(system('exit 3')) v:shell_error
"---
echo string(systemlist('exit 3')) v:shell_error
"---
echo string(systemlist('exit 3', '', 1)) v:shell_error
"---
echo string(systemlist('exit 3', 'x\ny', 0)) v:shell_error
"---
echo string(system('true')) v:shell_error
"---
echo string(systemlist('true')) v:shell_error
"---
echo string(systemlist('true', '', 1)) v:shell_error
"---
echo string(systemlist('true', 'x\ny', 0)) v:shell_error
"---
echo string(system('false')) v:shell_error
"---
echo string(systemlist('false')) v:shell_error
"---
echo string(systemlist('false', '', 1)) v:shell_error
"---
echo string(systemlist('false', 'x\ny', 0)) v:shell_error
"---
echo string(system('kill -9 $$')) v:shell_error
"---
echo string(systemlist('kill -9 $$')) v:shell_error
"---
echo string(systemlist('kill -9 $$', '', 1)) v:shell_error
"---
echo string(systemlist('kill -9 $$', 'x\ny', 0)) v:shell_error
"---
echo string(system('cat')) v:shell_error
"---
echo string(systemlist('cat')) v:shell_error
"---
echo string(systemlist('cat', '', 1)) v:shell_error
"---
echo string(systemlist('cat', 'x\ny', 0)) v:shell_error
"---
echo string(system('tr a-z A-Z')) v:shell_error
"---
echo string(systemlist('tr a-z A-Z')) v:shell_error
"---
echo string(systemlist('tr a-z A-Z', '', 1)) v:shell_error
"---
echo string(systemlist('tr a-z A-Z', 'x\ny', 0)) v:shell_error
"---
echo string(system('wc -c')) v:shell_error
"---
echo string(systemlist('wc -c')) v:shell_error
"---
echo string(systemlist('wc -c', '', 1)) v:shell_error
"---
echo string(systemlist('wc -c', 'x\ny', 0)) v:shell_error
"---
echo string(system('printf 'x\r\ny\r\n'')) v:shell_error
"---
echo string(systemlist('printf 'x\r\ny\r\n'')) v:shell_error
"---
echo string(systemlist('printf 'x\r\ny\r\n'', '', 1)) v:shell_error
"---
echo string(systemlist('printf 'x\r\ny\r\n'', 'x\ny', 0)) v:shell_error
"---
echo string(system('echo é😀')) v:shell_error
"---
echo string(systemlist('echo é😀')) v:shell_error
"---
echo string(systemlist('echo é😀', '', 1)) v:shell_error
"---
echo string(systemlist('echo é😀', 'x\ny', 0)) v:shell_error
"---
echo string(system('printf '\n'')) v:shell_error
"---
echo string(systemlist('printf '\n'')) v:shell_error
"---
echo string(systemlist('printf '\n'', '', 1)) v:shell_error
"---
echo string(systemlist('printf '\n'', 'x\ny', 0)) v:shell_error
"---
echo string(system('printf 'a\n\nb\n'')) v:shell_error
"---
echo string(systemlist('printf 'a\n\nb\n'')) v:shell_error
"---
echo string(systemlist('printf 'a\n\nb\n'', '', 1)) v:shell_error
"---
echo string(systemlist('printf 'a\n\nb\n'', 'x\ny', 0)) v:shell_error
"---
echo string(system('nosuchcommand_xyz')) v:shell_error
"---
echo string(systemlist('nosuchcommand_xyz')) v:shell_error
"---
echo string(systemlist('nosuchcommand_xyz', '', 1)) v:shell_error
"---
echo string(systemlist('nosuchcommand_xyz', 'x\ny', 0)) v:shell_error
"---
echo string(system('echo $0 | sed 's/.*\///'')) v:shell_error
"---
echo string(systemlist('echo $0 | sed 's/.*\///'')) v:shell_error
"---
echo string(systemlist('echo $0 | sed 's/.*\///'', '', 1)) v:shell_error
"---
echo string(systemlist('echo $0 | sed 's/.*\///'', 'x\ny', 0)) v:shell_error
"---
echo string(system('pwd | sed 's/.*\///'')) v:shell_error
"---
echo string(systemlist('pwd | sed 's/.*\///'')) v:shell_error
"---
echo string(systemlist('pwd | sed 's/.*\///'', '', 1)) v:shell_error
"---
echo string(systemlist('pwd | sed 's/.*\///'', 'x\ny', 0)) v:shell_error
"---
echo string(system('cat', )) v:shell_error
"---
echo string(systemlist('cat', )) v:shell_error
"---
echo string(system('wc -c', )) v:shell_error
"---
echo string(systemlist('wc -c', )) v:shell_error
"---
echo string(system('cat', 'in')) v:shell_error
"---
echo string(systemlist('cat', 'in')) v:shell_error
"---
echo string(system('wc -c', 'in')) v:shell_error
"---
echo string(systemlist('wc -c', 'in')) v:shell_error
"---
echo string(system('cat', 'in\n')) v:shell_error
"---
echo string(systemlist('cat', 'in\n')) v:shell_error
"---
echo string(system('wc -c', 'in\n')) v:shell_error
"---
echo string(systemlist('wc -c', 'in\n')) v:shell_error
"---
echo string(system('cat', ['a','b'])) v:shell_error
"---
echo string(systemlist('cat', ['a','b'])) v:shell_error
"---
echo string(system('wc -c', ['a','b'])) v:shell_error
"---
echo string(systemlist('wc -c', ['a','b'])) v:shell_error
"---
echo string(system('cat', ['a','b',''])) v:shell_error
"---
echo string(systemlist('cat', ['a','b',''])) v:shell_error
"---
echo string(system('wc -c', ['a','b',''])) v:shell_error
"---
echo string(systemlist('wc -c', ['a','b',''])) v:shell_error
"---
echo string(system('cat', [])) v:shell_error
"---
echo string(systemlist('cat', [])) v:shell_error
"---
echo string(system('wc -c', [])) v:shell_error
"---
echo string(systemlist('wc -c', [])) v:shell_error
"---
echo string(system('cat', ['a\nb'])) v:shell_error
"---
echo string(systemlist('cat', ['a\nb'])) v:shell_error
"---
echo string(system('wc -c', ['a\nb'])) v:shell_error
"---
echo string(systemlist('wc -c', ['a\nb'])) v:shell_error
"---
echo string(system('cat', '')) v:shell_error
"---
echo string(systemlist('cat', '')) v:shell_error
"---
echo string(system('wc -c', '')) v:shell_error
"---
echo string(systemlist('wc -c', '')) v:shell_error
"---
echo string(system('cat', 1)) v:shell_error
"---
echo string(systemlist('cat', 1)) v:shell_error
"---
echo string(system('wc -c', 1)) v:shell_error
"---
echo string(systemlist('wc -c', 1)) v:shell_error
"---
echo string(system('cat', 0z6162)) v:shell_error
"---
echo string(systemlist('cat', 0z6162)) v:shell_error
"---
echo string(system('wc -c', 0z6162)) v:shell_error
"---
echo string(systemlist('wc -c', 0z6162)) v:shell_error
"---
echo string(system('cat', {})) v:shell_error
"---
echo string(systemlist('cat', {})) v:shell_error
"---
echo string(system('wc -c', {})) v:shell_error
"---
echo string(systemlist('wc -c', {})) v:shell_error
"---
echo string(system('cat', 1.5)) v:shell_error
"---
echo string(systemlist('cat', 1.5)) v:shell_error
"---
echo string(system('wc -c', 1.5)) v:shell_error
"---
echo string(systemlist('wc -c', 1.5)) v:shell_error
"---
echo string(system('cat', v:null)) v:shell_error
"---
echo string(systemlist('cat', v:null)) v:shell_error
"---
echo string(system('wc -c', v:null)) v:shell_error
"---
echo string(systemlist('wc -c', v:null)) v:shell_error
"---
echo string(system(['echo','a','b']))
"---
echo string(system(['sh','-c','echo $1','x','y z']))
"---
echo string(system(['nosuchexe_xyz']))
echo v:shell_error
"---
echo string(system([]))
"---
echo string(system(['']))
"---
echo string(system([1]))
"---
echo string(system({}))
"---
echo string(system(1))
"---
echo string(system(1.5))
"---
echo string(system(v:null))
"---
echo string(system(0z61))
"---
echo string(system([[]]))
"---
echo string(systemlist(['printf','a\nb']))
"---
echo system()
"---
echo system('echo', 1, 2)
"---
echo systemlist('echo', 1, 2, 3)
"---
call setline(1, ['l1','l2','l3'])
echo string(system('cat', 1))
"---
echo string(system('cat', 99))
"---
echo string(system('cat', -1))
"---
let x = system('exit 7')
echo v:shell_error
let x = system('true')
echo v:shell_error
"---
set shell=sh
echo string(system('echo $0'))
"---
set shell=bash
echo string(system('echo $0'))
"---
set shell=nosuchshell
echo string(system('echo hi'))
echo v:shell_error
