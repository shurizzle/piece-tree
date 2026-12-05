function T(cmd)
  try
    execute a:cmd
  catch
    echo v:exception
  endtry
endfunction
function! Foo(...)
  echo 'Foo' a:000 expand('<amatch>') expand('<abuf>')
  return 1
endfunction
function! Bar()
  echo 'Bar'
endfunction
let base = nvim_create_autocmd('User', #{pattern: 'Base', command: 'echo "base"'})
echo type(base)
let id = nvim_create_autocmd('User', #{pattern: 'X', callback: 'Foo'})
echo id - base
let g = nvim_create_augroup('G', {})
let id2 = nvim_create_autocmd(['User','BufEnter'], #{pattern: 'X,Y', callback: 'Bar', desc: 'dd', group: g})
echo id2 - base
let id3 = nvim_create_autocmd('User', #{command: 'echo "cmd" expand("<amatch>")', once: v:true})
let id4 = nvim_create_autocmd('User', #{command: 'echo "desc"', desc: 'some desc', pattern: ['P1', 'P2,P3'], group: 'G'})
autocmd User
autocmd G
for d in nvim_get_autocmds(#{event: 'User'}) | call remove(d, 'id') | echo sort(items(d)) | endfor
doautocmd User X
doautocmd User X
doautocmd User P2
for d in nvim_get_autocmds(#{group: 'G'}) | echo d.event d.pattern d.id - base get(d, 'desc', '-') get(d, 'callback', '-') d.command get(d, 'group_name', '-') | endfor
for d in nvim_get_autocmds(#{group: g, event: ['BufEnter']}) | echo d.event d.pattern | endfor
for d in nvim_get_autocmds(#{pattern: 'P3'}) | echo d.event d.pattern | endfor
for d in nvim_get_autocmds(#{pattern: ['P1', 'Y']}) | echo d.event d.pattern | endfor
for d in nvim_get_autocmds(#{id: id4}) | echo d.event d.pattern | endfor
call T("call nvim_create_autocmd('Nope', #{command: 'x'})")
call T("call nvim_create_autocmd('User', {})")
call T("call nvim_create_autocmd('User', #{command: 'x', callback: 'F'})")
call T("call nvim_create_autocmd('User', #{command: 'x', group: 'none'})")
call T("call nvim_create_autocmd('User', #{command: 'x', group: 99})")
call T("call nvim_create_autocmd('User', #{command: 'x', group: 1.5})")
call T("call nvim_create_autocmd('User', #{callback: 1})")
call T("call nvim_create_autocmd('User', #{callback: function('Foo')})")
call T("call nvim_create_autocmd([], #{command: 'x'})")
call T("call nvim_create_autocmd(1, #{command: 'x'})")
call T("call nvim_create_autocmd([1], #{command: 'x'})")
call T("call nvim_create_autocmd('User', #{command: 'x', bad: 1})")
call T("call nvim_create_autocmd('User', #{command: 'x', pattern: 'a', buffer: 0})")
call T("call nvim_create_autocmd('User', #{command: 'x', buf: 0, buffer: 0})")
call T("call nvim_create_autocmd('User', #{command: 'x', buffer: 99})")
call T("call nvim_create_autocmd('User', #{command: 'x', pattern: 1})")
call T("call nvim_create_autocmd('User', 1)")
call T("call nvim_del_autocmd(999999)")
call T("call nvim_del_autocmd(0)")
call T("call nvim_get_autocmds(#{group: 'none'})")
call T("call nvim_get_autocmds(#{group: 99})")
call T("call nvim_get_autocmds(#{event: 'Nope'})")
call T("call nvim_get_autocmds(#{event: 1})")
call T("call nvim_get_autocmds(#{pattern: 'a', buf: 0})")
call T("call nvim_get_autocmds(#{pattern: 1})")
call T("call nvim_get_autocmds(#{x: 1})")
let lid = nvim_create_autocmd('BufEnter', #{buffer: 0, command: 'echo "local"'})
for d in nvim_get_autocmds(#{buffer: 0}) | echo d.event d.pattern d.buflocal d.buf d.buffer | endfor
for d in nvim_get_autocmds(#{buf: [bufnr()]}) | echo d.event d.pattern | endfor
autocmd BufEnter
call nvim_del_autocmd(id2)
for d in nvim_get_autocmds(#{group: 'G'}) | echo d.event d.pattern | endfor
echo nvim_create_augroup('G', #{clear: v:false}) == g
for d in nvim_get_autocmds(#{group: 'G'}) | echo d.event d.pattern | endfor
echo nvim_create_augroup('G', {}) == g
echo nvim_get_autocmds(#{group: 'G'})
let h = nvim_create_augroup('H', {})
call nvim_create_autocmd('User', #{group: h, command: 'echo "inH"'})
call nvim_del_augroup_by_name('H')
call T("call nvim_del_augroup_by_name('H')")
call T("call nvim_del_augroup_by_id(99999)")
call T("call nvim_create_augroup('K', #{bad: 1})")
let k = nvim_create_augroup('K', {})
call nvim_del_augroup_by_id(k)
echo exists('#K')
call nvim_create_autocmd('User', #{pattern: 'E', command: 'echo "E" expand("<amatch>") expand("<afile>")'})
call nvim_exec_autocmds('User', #{pattern: 'E', data: 5})
call nvim_exec_autocmds('User', {})
call nvim_exec_autocmds(['User'], #{pattern: ['E', 'X']})
call nvim_create_augroup('M', {})
call nvim_create_autocmd('User', #{group: 'M', pattern: 'E', command: 'echo "M"'})
call nvim_exec_autocmds('User', #{pattern: 'E', group: 'M'})
call T("call nvim_exec_autocmds('Nope', {})")
call T("call nvim_exec_autocmds('User', #{group: 'none'})")
call T("call nvim_exec_autocmds('User', #{pattern: 'E', buffer: 0})")
call T("call nvim_exec_autocmds('User', #{buffer: 99})")
call nvim_exec_autocmds('BufEnter', #{buffer: 0})
call nvim_clear_autocmds(#{event: 'User', pattern: 'E'})
autocmd User E
call nvim_clear_autocmds(#{group: 'M'})
autocmd M
call nvim_clear_autocmds(#{buffer: 0})
autocmd BufEnter
call nvim_clear_autocmds(#{event: ['User']})
autocmd User
call T("call nvim_clear_autocmds(#{event: 'Nope'})")
call T("call nvim_clear_autocmds(#{pattern: 'a', buffer: 0})")
call T("call nvim_clear_autocmds(#{group: 'none'})")
call T("call nvim_create_autocmd('user', #{command: 'echo \"lc\"', pattern: 'lc'})")
for d in nvim_get_autocmds(#{pattern: 'lc'}) | echo d.event d.pattern | endfor
call T("call nvim_create_autocmd('User', #{command: 'x', desc: 1})")
call T("call nvim_create_autocmd('User', #{command: 'x', once: 'x'})")
call T("call nvim_create_autocmd('User', #{command: 'x', pattern: ['a', 1]})")
call T("call nvim_create_autocmd('User', #{callback: 'NoSuchFunc', pattern: 'NF'})")
doautocmd User NF
call nvim_create_autocmd('User', #{pattern: 'L', command: 'echo "a very long command that goes on and on and on and on and on and on and on and on"', desc: 'and a description too'})
autocmd User L
call T("call nvim_create_augroup(1, {})")
call T("call nvim_del_autocmd('x')")
