let g:o = []
function! Out(id, d, e) abort
  call add(g:o, ['out', a:id, a:d, a:e])
endfunction
function! Err(id, d, e) abort
  call add(g:o, ['err', a:id, a:d, a:e])
endfunction
function! Exit(id, c, e) abort
  call add(g:o, ['exit', a:id, a:c, a:e])
endfunction
let g:j = jobstart(['/bin/sh', '-c', 'printf "a\nb"; printf "e" >&2; exit 3'], {'on_stdout': 'Out', 'on_stderr': 'Err', 'on_exit': 'Exit', 'stdout_buffered': 1, 'stderr_buffered': 1})
echo 'id' g:j 'pid' (jobpid(g:j) > 0)
let g:i = nvim_get_chan_info(g:j)
echo 'info' g:i.id string(g:i.argv) g:i.mode g:i.stream
echo 'wait' string(jobwait([g:j]))
let g:j2 = jobstart(['/bin/sh', '-c', 'exit 0'])
echo 'wait2' string(jobwait([g:j2]))
sleep 20m
echo 'out' string(g:o)
echo 'freed' string(nvim_get_chan_info(g:j)) string(nvim_get_chan_info(g:j2))
"---
let g:o = []
function! Out(id, d, e) abort
  call add(g:o, ['out', a:id, a:d, a:e])
endfunction
function! Exit(id, c, e) abort
  call add(g:o, ['exit', a:id, a:c, a:e])
endfunction
let g:j = jobstart(['/bin/sh', '-c', 'printf x; exit 2'], {'on_stdout': 'Out', 'on_exit': 'Exit'})
echo 'id' g:j
echo 'wait' string(jobwait([g:j]))
sleep 20m
echo 'out' string(g:o)
"---
let g:o = []
function! Out(id, d, e) abort
  call add(g:o, ['out', a:id, a:d, a:e])
endfunction
function! Exit(id, c, e) abort
  call add(g:o, ['exit', a:id, a:c, a:e])
endfunction
let g:j = jobstart(['cat'], {'on_stdout': 'Out', 'on_exit': 'Exit', 'stdout_buffered': 1})
echo 'send' g:j chansend(g:j, "one\ntwo\n") chansend(g:j, ['three', 'four']) chansend(g:j, 0z4142) chansend(g:j, [])
echo 'close' chanclose(g:j, 'stdin') chanclose(g:j, 'stdin')
echo 'wait' string(jobwait([g:j]))
sleep 20m
echo 'out' string(g:o)
"---
let g:o = []
function! Out(id, d, e) abort
  call add(g:o, ['out', a:id, a:d, a:e])
endfunction
function! Exit(id, c, e) abort
  call add(g:o, ['exit', a:id, a:c, a:e])
endfunction
let g:j = jobstart(['/bin/sh', '-c', 'sleep 5'], {'on_stdout': 'Out', 'on_exit': 'Exit', 'stdout_buffered': 1})
echo 'pid' (jobpid(g:j) > 0)
echo 'stop' jobstop(g:j)
echo 'wait' string(jobwait([g:j]))
sleep 60m
echo 'out' string(g:o)
"---
set shell=/bin/sh
let g:o = []
function! Out(id, d, e) abort
  call add(g:o, ['out', a:d])
endfunction
function! Exit(id, c, e) abort
  call add(g:o, ['exit', a:c])
endfunction
let g:a = jobstart('printf "str"', {'on_stdout': 'Out', 'stdout_buffered': 1, 'on_exit': 'Exit'})
echo 'wa' string(jobwait([g:a]))
let g:b = jobstart(['/bin/sh', '-c', 'printf "%s|%s|%s" "$FOO" "$BAR" "$TERM"'], {'env': {'FOO': 'x', 'BAR': 'y'}, 'on_stdout': 'Out', 'stdout_buffered': 1})
echo 'wb' string(jobwait([g:b]))
let g:c = jobstart(['/bin/sh', '-c', 'printf "%s|%s" "${FOO-unset}" "${PATH:+path}"'], {'clear_env': 1, 'env': {'FOO': 'yes'}, 'on_stdout': 'Out', 'stdout_buffered': 1})
echo 'wc' string(jobwait([g:c]))
let g:d = jobstart(['/bin/sh', '-c', 'read x; printf "read=%s" "$x"'], {'stdin': 'null', 'on_stdout': 'Out', 'stdout_buffered': 1})
echo 'wd' string(jobwait([g:d]))
let g:e = jobstart(['/bin/sh', '-c', 'printf ok'], {'cwd': '/tmp', 'on_stdout': 'Out', 'stdout_buffered': 1})
echo 'we' string(jobwait([g:e]))
sleep 40m
echo 'o' string(g:o)
"---
set shell=/bin/sh
let g:o = []
function! Out(id, d, e) abort
  call add(g:o, ['out', a:d])
endfunction
function! Exit(id, c, e) abort
  call add(g:o, ['exit', a:c])
endfunction
let g:p = jobstart(['/bin/sh', '-c', 'stty size; printf "zed"; printf "perr" >&2; exit 5'], {'pty': 1, 'width': 41, 'height': 12, 'stdout_buffered': 1, 'on_stdout': 'Out', 'on_stderr': 'Out', 'on_exit': 'Exit'})
let g:i = nvim_get_chan_info(g:p)
echo 'pinfo' g:i.id string(g:i.argv) g:i.mode g:i.stream (len(g:i.pty) > 0)
echo 'pwait' string(jobwait([g:p]))
let g:r = jobstart(['/bin/sh', '-c', 'sleep 0.1; stty size'], {'pty': 1, 'width': 20, 'height': 5, 'stdout_buffered': 1, 'on_stdout': 'Out'})
echo 'resize' jobresize(g:r, 55, 9)
echo 'rw' string(jobwait([g:r]))
let g:pe = jobstart(['/bin/sh', '-c', 'printf "%s|%s|%s" "$TERM" "$COLUMNS" "$FOO"'], {'pty': 1, 'env': {'FOO': 'yes'}, 'stdout_buffered': 1, 'on_stdout': 'Out'})
echo 'pew' string(jobwait([g:pe]))
sleep 40m
echo 'pout' string(map(copy(g:o), 'map(v:val, "type(v:val) == v:t_list ? map(copy(v:val), ''trim(v:val, \"\\r\")'') : v:val")'))
"---
function! Try(expr) abort
  try
    let r = eval(a:expr)
    echo a:expr '=>' string(r)
  catch
    echo a:expr 'ERR' v:exception
  endtry
endfunction
call Try('nvim_get_chan_info(0)')
call Try('nvim_get_chan_info(1)')
call Try('nvim_get_chan_info(2)')
call Try('nvim_get_chan_info(999)')
call Try('nvim_get_chan_info(-1)')
call Try('nvim_get_chan_info("x")')
let g:j = jobstart(['/bin/sh', '-c', 'printf hi; exit 2'], {})
echo 'id' g:j
sleep 20m
let g:o = []
function! Out(id, d, e) abort
  call add(g:o, ['out', a:id, a:d, a:e])
endfunction
function! Exit(id, c, e) abort
  call add(g:o, ['exit', a:id, a:c, a:e])
endfunction
let g:j = jobstart(['/bin/sh', '-c', 'printf hi; exit 2'], {'on_stdout': 'Out', 'on_exit': 'Exit', 'stdout_buffered': 1})
echo 'id2' g:j
sleep 30m
call jobwait([g:j])
echo 'out' string(g:o)
call Try('jobwait([' . g:j . '])')
call Try('nvim_get_chan_info(' . g:j . ')')
call Try('jobpid(' . g:j . ')')
call Try('jobstop(' . g:j . ')')
call Try('chansend(' . g:j . ', "x")')
call Try('chanclose(' . g:j . ')')
call Try('chanclose(' . g:j . ')')
call Try('chanclose(' . g:j . ', "stdout")')
call Try('chanclose(' . g:j . ', "rpc")')
call Try('chanclose(' . g:j . ', "bogus")')
call Try('jobwait([999])')
call Try('jobstop(999)')
call Try('jobpid(999)')
call Try('chansend(999, "x")')
call Try('chanclose(999)')
call Try('jobresize(2, 1, 2)')
"---
set shell=/bin/sh
function! Try(expr) abort
  try
    let r = eval(a:expr)
    echo a:expr '=>' string(r)
  catch
    echo a:expr 'ERR' v:exception
  endtry
endfunction
call Try('jobstart([])')
call Try('jobstart(5)')
call Try('jobstart(["nonexistent_cmd_xyz"])')
call Try('jobstart(["/bin/sh"], [])')
call Try('jobstart(["/bin/sh"], {"stdin": "bad"})')
call Try('jobstart(["/bin/sh"], {"cwd": "/nonexistent_xyz"})')
call Try('jobstart(["/bin/sh"], {"env": []})')
call Try('jobstart(["/bin/sh"], {"on_stdout": 1})')
call Try('jobstart(["/bin/sh"], {"on_stdout": "1bad"})')
call Try('jobstart(["/bin/sh"], {"pty": 1, "rpc": 1})')
call Try('jobstart(["/bin/sh"], {"pty": 1, "detach": 1})')
call Try('jobstart(["/bin/sh"], {"term": "x"})')
call Try('jobwait("x")')
call Try('jobwait([1], "x")')
call Try('jobstop("x")')
call Try('jobpid("x")')
call Try('jobresize(1, "x", 2)')
call Try('chansend("x", "y")')
call Try('chanclose("x")')
call Try('sandbox jobstart(["/bin/sh"])')
let g:j = jobstart(['/bin/sh', '-c', 'sleep 5'], {})
call Try('jobresize(' . g:j . ', 1, 2)')
call jobstop(g:j)
call jobwait([g:j])
"---
let g:x = 0
call timer_start(20, {-> execute('let g:x = 1')})
echo 'w1' wait(300, 'g:x') g:x
let g:y = 0
echo 'w2' wait(20, 'g:y')
echo 'w3' wait(10, '1')
echo 'w4' wait(50, {-> 1})
echo 'w5' wait(50, '0')
echo 'w6' wait(50, 'nosuchvar')
let g:done = 0
function! Exit(id, c, e) abort
  let g:done = a:c
endfunction
let g:j = jobstart(['/bin/sh', '-c', 'sleep 0.05; exit 3'], {'on_exit': 'Exit'})
echo 'w7' wait(2000, 'g:done') g:done
sleep 20m
function! Try(expr) abort
  try
    let r = eval(a:expr)
    echo a:expr '=>' string(r)
  catch
    echo a:expr 'ERR' v:exception
  endtry
endfunction
call Try('wait("x", {-> 1})')
call Try('wait(10, {-> 1}, 0)')
call Try('wait(10, {-> 1}, "x")')
call Try('wait(10, {-> 1}, -1)')
"---
let g:o = []
function! Out(id, d, e) abort
  call add(g:o, [a:d])
endfunction
function! Exit(id, c, e) abort
  call add(g:o, ['exit', a:c])
endfunction
let g:j = jobstart(['cat'], {'on_stdout': 'Out', 'stdout_buffered': 1, 'on_exit': 'Exit'})
call chansend(g:j, ['a' . "\n" . 'b', ''])
call chanclose(g:j, 'stdin')
echo 'w' string(jobwait([g:j]))
sleep 20m
echo 'nul' string(g:o)
let g:opt = {'stdout_buffered': 1}
let g:j2 = jobstart(['/bin/sh', '-c', 'printf "k"'], g:opt)
echo 'w2' string(jobwait([g:j2]))
sleep 20m
echo 'self' string(g:opt.stdout)
let g:o = []
let g:j3 = jobstart(['/bin/sh', '-c', 'exit 6'], {'detach': 1, 'on_exit': 'Exit'})
echo 'w3' string(jobwait([g:j3]))
sleep 20m
echo 'det' string(g:o)
let g:st = ''
let g:j4 = jobstart(['/bin/sh', '-c', 'exit 0'], {'on_exit': {id, c, e -> execute('let g:st = state("c")')}})
echo 'w4' string(jobwait([g:j4]))
sleep 20m
echo 'st' g:st
"---
let g:j = jobstart(['/bin/sh', '-c', 'sleep 5'], {})
echo 't0' string(jobwait([g:j], 0)) string(jobwait([g:j], 10))
echo 'stop' jobstop(g:j) string(jobwait([g:j], 0))
let g:j2 = jobstart(['/bin/sh', '-c', 'exit 0'], {})
echo 'w2' string(jobwait([g:j2]))
sleep 30m
"---
function! Try(expr) abort
  try
    let r = eval(a:expr)
    echo a:expr '=>' string(r)
  catch
    echo a:expr 'ERR' v:exception
  endtry
endfunction
let g:c = jobstart(['cat'], {})
echo 'close' chanclose(g:c, 'stdin')
call Try('chansend(' . g:c . ', "x")')
call Try('chanclose(' . g:c . ', "stdin")')
call Try('chanclose(' . g:c . ', "stderr")')
call Try('chanclose(' . g:c . ', "stdout")')
echo 'stop' jobstop(g:c)
let g:k = jobstart(['/bin/sh', '-c', 'exit 0'])
echo 'w' string(jobwait([g:k]))
call Try('chansend(' . g:k . ', "x")')
call Try('chanclose(' . g:k . ')')
call Try('jobpid(' . g:k . ')')
sleep 30m
"---
set termguicolors
let g:o = []
function! Out(id, d, e) abort
  call add(g:o, a:d)
endfunction
let g:p1 = jobstart(['/bin/sh', '-c', 'printf "%s|%s" "$TERM" "$COLORTERM"'], {'pty': 1, 'stdout_buffered': 1, 'on_stdout': 'Out'})
echo 'w1' string(jobwait([g:p1]))
let g:p2 = jobstart(['/bin/sh', '-c', 'printf "%s|%s" "$TERM" "$COLORTERM"'], {'pty': 1, 'TERM': 'vt100', 'stdout_buffered': 1, 'on_stdout': 'Out'})
echo 'w2' string(jobwait([g:p2]))
let g:p3 = jobstart(['/bin/sh', '-c', 'printf "%s|%s" "$TERM" "$COLORTERM"'], {'pty': 1, 'env': {'TERM': 'envterm'}, 'stdout_buffered': 1, 'on_stdout': 'Out'})
echo 'w3' string(jobwait([g:p3]))
sleep 30m
echo 'o' string(g:o)
"---
echo 'w1' wait(-1, '1')
echo 'w2' wait(200, {-> [1]})
let g:done = 0
function! Exit(id, c, e) abort
  let g:done = a:c
endfunction
let g:j2 = jobstart(['/bin/sh', '-c', 'sleep 0.03; exit 4'], {'on_exit': 'Exit'})
echo 'w4' wait(-1, 'g:done') g:done
sleep 30m
"---
let g:o = []
function! Out(id, d, e) abort
  call add(g:o, ['out', a:d, a:e])
endfunction
function! Err(id, d, e) abort
  call add(g:o, ['err', a:d, a:e])
endfunction
function! Exit(id, c, e) abort
  call add(g:o, ['exit', a:c, a:e])
endfunction
let g:j = jobstart(['/bin/sh', '-c', 'sleep 3 & echo hi; echo e >&2; exit 5'], {'on_stdout': 'Out', 'on_stderr': 'Err', 'on_exit': 'Exit'})
echo 'wait' string(jobwait([g:j], 2000))
echo 'o' string(g:o)
sleep 20m
echo 'o2' string(g:o)
echo 'info' string(nvim_get_chan_info(g:j))
"---
let g:o = []
function! Out(id, d, e) abort
  call add(g:o, ['out', a:d, a:e])
endfunction
function! Exit(id, c, e) abort
  call add(g:o, ['exit', a:c, a:e])
endfunction
let g:j = jobstart(['/bin/sh', '-c', 'sleep 3 & printf "a\nb"'], {'on_stdout': 'Out', 'on_stderr': 'Out', 'on_exit': 'Exit', 'stdout_buffered': 1, 'stderr_buffered': 1})
echo 'wait' string(jobwait([g:j], 2000))
sleep 20m
echo 'o' string(g:o)
let g:d = {}
let g:k = jobstart(['/bin/sh', '-c', 'sleep 3 & printf x; printf y >&2'], {'stdout_buffered': 1, 'stderr_buffered': 1})
echo 'wait2' string(jobwait([g:k], 2000))
sleep 20m
echo 'wait3' string(jobwait([g:k], 0))
"---
let g:o = []
function! Out(id, d, e) abort
  call add(g:o, ['out', a:d, a:e])
endfunction
function! Exit(id, c, e) abort
  call add(g:o, ['exit', a:c, a:e])
endfunction
let g:j = jobstart(['/bin/sh', '-c', 'sleep 3 & printf hi'], {'pty': 1, 'on_stdout': 'Out', 'on_exit': 'Exit', 'stdout_buffered': 1})
echo 'wait' string(jobwait([g:j], 2000))
sleep 20m
echo 'o' string(g:o)
"---
let g:o = []
function! Exit(id, c, e) abort
  call add(g:o, ['exit', a:c])
endfunction
let g:j = jobstart(['/bin/sh', '-c', 'sleep 3 & exit 1'], {'on_exit': 'Exit'})
echo 'wait' string(jobwait([g:j], 2000))
sleep 20m
echo 'o' string(g:o)
